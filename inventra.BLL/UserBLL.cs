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
    }
}