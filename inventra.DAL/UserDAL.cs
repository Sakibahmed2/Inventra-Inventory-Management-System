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
    }
}