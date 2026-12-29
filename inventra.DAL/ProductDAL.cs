using System;
using System.Data;
using System.Data.SqlClient;

namespace inventra.DAL
{
    public class ProductDAL
    {
        public DataTable GetProducts(string search = null, int? categoryId = null)
        {
            string sql = @"SELECT p.Id, p.SKU, p.Name, p.CategoryId, c.Name AS CategoryName,
                                  p.UnitPrice, p.Quantity, p.LowStockThreshold, p.IsActive, p.CreatedAt
                           FROM dbo.Products p
                           INNER JOIN dbo.Categories c ON p.CategoryId = c.Id
                           WHERE p.IsActive = 1
                             AND (@Search IS NULL OR p.SKU LIKE '%' + @Search + '%' OR p.Name LIKE '%' + @Search + '%')
                             AND (@CategoryId IS NULL OR p.CategoryId = @CategoryId)
                           ORDER BY p.Name";

            SqlParameter[] parameters = {
                new SqlParameter("@Search", string.IsNullOrWhiteSpace(search) ? (object)DBNull.Value : search.Trim()),
                new SqlParameter("@CategoryId", categoryId.HasValue && categoryId.Value > 0 ? (object)categoryId.Value : DBNull.Value)
            };

            return DbHelper.ExecuteQuery(sql, parameters);
        }

        public DataRow GetProductById(int id)
        {
            string sql = @"SELECT Id, SKU, Name, CategoryId, UnitPrice, Quantity, LowStockThreshold
                   FROM dbo.Products
                   WHERE Id = @Id AND IsActive = 1";
            SqlParameter[] parameters = { new SqlParameter("@Id", id) };
            DataTable dt = DbHelper.ExecuteQuery(sql, parameters);
            return dt.Rows.Count > 0 ? dt.Rows[0] : null;
        }

        public bool SkuExists(string sku, int? excludeId = null)
        {
            string sql = @"SELECT COUNT(*) FROM dbo.Products 
                           WHERE SKU = @SKU AND (@ExcludeId IS NULL OR Id <> @ExcludeId)";
            SqlParameter[] parameters = {
                new SqlParameter("@SKU", sku.Trim()),
                new SqlParameter("@ExcludeId", excludeId.HasValue ? (object)excludeId.Value : DBNull.Value)
            };
            return Convert.ToInt32(DbHelper.ExecuteScalar(sql, parameters)) > 0;
        }

        public int InsertProduct(string sku, string name, int categoryId, decimal unitPrice, int quantity, int lowStockThreshold)
        {
            string sql = @"INSERT INTO dbo.Products (SKU, Name, CategoryId, UnitPrice, Quantity, LowStockThreshold)
                           VALUES (@SKU, @Name, @CategoryId, @UnitPrice, @Quantity, @LowStockThreshold)";
            SqlParameter[] parameters = {
                new SqlParameter("@SKU", sku),
                new SqlParameter("@Name", name),
                new SqlParameter("@CategoryId", categoryId),
                new SqlParameter("@UnitPrice", unitPrice),
                new SqlParameter("@Quantity", quantity),
                new SqlParameter("@LowStockThreshold", lowStockThreshold)
            };
            return DbHelper.ExecuteNonQuery(sql, parameters);
        }

        public int UpdateProduct(int id, string sku, string name, int categoryId, decimal unitPrice, int lowStockThreshold)
        {
            string sql = @"UPDATE dbo.Products
                           SET SKU = @SKU, Name = @Name, CategoryId = @CategoryId,
                               UnitPrice = @UnitPrice, LowStockThreshold = @LowStockThreshold
                           WHERE Id = @Id";
            SqlParameter[] parameters = {
                new SqlParameter("@Id", id),
                new SqlParameter("@SKU", sku),
                new SqlParameter("@Name", name),
                new SqlParameter("@CategoryId", categoryId),
                new SqlParameter("@UnitPrice", unitPrice),
                new SqlParameter("@LowStockThreshold", lowStockThreshold)
            };
            return DbHelper.ExecuteNonQuery(sql, parameters);
        }

        public int SoftDeleteProduct(int id)
        {
            string sql = "UPDATE dbo.Products SET IsActive = 0 WHERE Id = @Id";
            SqlParameter[] parameters = {
                new SqlParameter("@Id", id)
            };
            return DbHelper.ExecuteNonQuery(sql, parameters);
        }


    }
}