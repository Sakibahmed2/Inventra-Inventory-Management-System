using System.Data;
using System.Data.SqlClient;

namespace inventra.DAL
{
    public class CategoryDAL
    {
        public DataTable GetAllCategories()
        {
            return DbHelper.ExecuteQuery("SELECT Id, Name, Description, CreatedAt FROM dbo.Categories ORDER BY Name");
        }

        public int InsertCategory(string name, string description)
        {
            string sql = "INSERT INTO dbo.Categories (Name, Description) VALUES (@Name, @Description)";
            SqlParameter[] parameters = {
                new SqlParameter("@Name", name),
                new SqlParameter("@Description", (object)description ?? System.DBNull.Value)
            };
            return DbHelper.ExecuteNonQuery(sql, parameters);
        }

        public int UpdateCategory(int id, string name, string description)
        {
            string sql = "UPDATE dbo.Categories SET Name = @Name, Description = @Description WHERE Id = @Id";
            SqlParameter[] parameters = {
                new SqlParameter("@Id", id),
                new SqlParameter("@Name", name),
                new SqlParameter("@Description", (object)description ?? System.DBNull.Value)
            };
            return DbHelper.ExecuteNonQuery(sql, parameters);
        }

        public int CountProductsInCategory(int categoryId)
        {
            string sql = "SELECT COUNT(*) FROM dbo.Products WHERE CategoryId = @CategoryId AND IsActive = 1";
            SqlParameter[] parameters = {
                new SqlParameter("@CategoryId", categoryId)
            };
            return System.Convert.ToInt32(DbHelper.ExecuteScalar(sql, parameters));
        }

        public int DeleteCategory(int id)
        {
            string sql = "DELETE FROM dbo.Categories WHERE Id = @Id";
            SqlParameter[] parameters = {
                new SqlParameter("@Id", id)
            };
            return DbHelper.ExecuteNonQuery(sql, parameters);
        }

        public DataRow GetCategoryById(int id)
        {
            string sql = "SELECT Id, Name, Description FROM dbo.Categories WHERE Id = @Id";
            SqlParameter[] parameters = { new SqlParameter("@Id", id) };
            DataTable dt = DbHelper.ExecuteQuery(sql, parameters);
            return dt.Rows.Count > 0 ? dt.Rows[0] : null;
        }
    }
}