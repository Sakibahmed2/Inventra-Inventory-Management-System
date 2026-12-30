using System;
using System.Data;
using System.Data.SqlClient;

namespace inventra.DAL
{
    public class UserDAL
    {
        public DataRow GetActiveUserByUsername(string username)
        {
            string sql = @"SELECT Id, Username, PasswordHash, FullName, Role 
                           FROM dbo.Users 
                           WHERE Username = @Username AND IsActive = 1";

            SqlParameter[] parameters = {
                new SqlParameter("@Username", username)
            };

            DataTable dt = DbHelper.ExecuteQuery(sql, parameters);
            return dt.Rows.Count > 0 ? dt.Rows[0] : null;
        }

        public DataTable GetAllUsers()
        {
            string sql = @"SELECT Id, Username, FullName, Role, IsActive, CreatedAt
                   FROM dbo.Users
                   ORDER BY CreatedAt DESC, Id DESC";
            return DbHelper.ExecuteQuery(sql);
        }

        public DataRow GetUserById(int id)
        {
            string sql = "SELECT Id, Username, FullName, Role, IsActive FROM dbo.Users WHERE Id = @Id";
            SqlParameter[] parameters = { new SqlParameter("@Id", id) };
            DataTable dt = DbHelper.ExecuteQuery(sql, parameters);
            return dt.Rows.Count > 0 ? dt.Rows[0] : null;
        }

        public bool UsernameExists(string username, int? excludeId = null)
        {
            string sql = @"SELECT COUNT(*) FROM dbo.Users
                   WHERE Username = @Username AND (@ExcludeId IS NULL OR Id <> @ExcludeId)";
            SqlParameter[] parameters = {
        new SqlParameter("@Username", username.Trim()),
        new SqlParameter("@ExcludeId", excludeId.HasValue ? (object)excludeId.Value : DBNull.Value)
    };
            return Convert.ToInt32(DbHelper.ExecuteScalar(sql, parameters)) > 0;
        }

        public int InsertUser(string username, string passwordHash, string fullName, string role, bool isActive)
        {
            string sql = @"INSERT INTO dbo.Users (Username, PasswordHash, FullName, Role, IsActive)
                   VALUES (@Username, @PasswordHash, @FullName, @Role, @IsActive)";
            SqlParameter[] parameters = {
        new SqlParameter("@Username", username),
        new SqlParameter("@PasswordHash", passwordHash),
        new SqlParameter("@FullName", fullName),
        new SqlParameter("@Role", role),
        new SqlParameter("@IsActive", isActive)
    };
            return DbHelper.ExecuteNonQuery(sql, parameters);
        }

        public int UpdateUser(int id, string fullName, string role, bool isActive, string newPasswordHash = null)
        {
            string sql = newPasswordHash == null
                ? "UPDATE dbo.Users SET FullName = @FullName, Role = @Role, IsActive = @IsActive WHERE Id = @Id"
                : "UPDATE dbo.Users SET FullName = @FullName, Role = @Role, IsActive = @IsActive, PasswordHash = @PasswordHash WHERE Id = @Id";

            if (newPasswordHash == null)
            {
                SqlParameter[] parameters = {
            new SqlParameter("@Id", id),
            new SqlParameter("@FullName", fullName),
            new SqlParameter("@Role", role),
            new SqlParameter("@IsActive", isActive)
        };
                return DbHelper.ExecuteNonQuery(sql, parameters);
            }
            else
            {
                SqlParameter[] parameters = {
            new SqlParameter("@Id", id),
            new SqlParameter("@FullName", fullName),
            new SqlParameter("@Role", role),
            new SqlParameter("@IsActive", isActive),
            new SqlParameter("@PasswordHash", newPasswordHash)
        };
                return DbHelper.ExecuteNonQuery(sql, parameters);
            }
        }

        public int ToggleUserActive(int id, bool isActive)
        {
            string sql = "UPDATE dbo.Users SET IsActive = @IsActive WHERE Id = @Id";
            SqlParameter[] parameters = {
        new SqlParameter("@Id", id),
        new SqlParameter("@IsActive", isActive)
    };
            return DbHelper.ExecuteNonQuery(sql, parameters);
        }
    }
}