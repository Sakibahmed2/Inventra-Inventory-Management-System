using System;
using System.Data;
using System.Security.Cryptography;
using System.Text;
using inventra.DAL;

namespace inventra.BLL
{
    public class UserBLL
    {
        private readonly UserDAL _userDal = new UserDAL();

        public DataRow Authenticate(string username, string password)
        {
            if (string.IsNullOrWhiteSpace(username) || string.IsNullOrWhiteSpace(password))
                return null;

            DataRow user = _userDal.GetActiveUserByUsername(username.Trim());
            if (user == null)
                return null;

            string storedHash = user["PasswordHash"].ToString();
            string inputHash = HashPassword(password);

            if (storedHash == inputHash)
                return user;

            return null;
        }

        public static string HashPassword(string password)
        {
            using (SHA256 sha = SHA256.Create())
            {
                byte[] bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder sb = new StringBuilder();
                foreach (byte b in bytes)
                    sb.Append(b.ToString("x2"));
                return sb.ToString();
            }
        }

        public DataTable GetAllUsers() => _userDal.GetAllUsers();

        public DataRow GetUserById(int id) => id > 0 ? _userDal.GetUserById(id) : null;

        public void AddUser(string username, string password, string fullName, string role, bool isActive)
        {
            if (string.IsNullOrWhiteSpace(username)) throw new ArgumentException("Username is required.");
            if (string.IsNullOrWhiteSpace(password) || password.Length < 6)
                throw new ArgumentException("Password must be at least 6 characters.");
            if (string.IsNullOrWhiteSpace(fullName)) throw new ArgumentException("Full name is required.");
            if (role != "Admin" && role != "Staff") throw new ArgumentException("Invalid role.");

            string cleanUser = username.Trim().ToLower();
            if (_userDal.UsernameExists(cleanUser))
                throw new InvalidOperationException($"Username '{cleanUser}' already exists.");

            _userDal.InsertUser(cleanUser, HashPassword(password), fullName.Trim(), role, isActive);
        }

        public void UpdateUser(int id, string fullName, string role, bool isActive, string newPassword)
        {
            if (id <= 0) throw new ArgumentException("Invalid user ID.");
            if (string.IsNullOrWhiteSpace(fullName)) throw new ArgumentException("Full name is required.");
            if (role != "Admin" && role != "Staff") throw new ArgumentException("Invalid role.");

            string hash = null;
            if (!string.IsNullOrWhiteSpace(newPassword))
            {
                if (newPassword.Length < 6) throw new ArgumentException("New password must be at least 6 characters.");
                hash = HashPassword(newPassword);
            }

            _userDal.UpdateUser(id, fullName.Trim(), role, isActive, hash);
        }

        public void SetUserStatus(int id, bool isActive, int currentUserId)
        {
            if (id == currentUserId && !isActive)
                throw new InvalidOperationException("You cannot deactivate your own account.");

            _userDal.ToggleUserActive(id, isActive);
        }
    }
}