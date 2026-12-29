using System;
using System.Data;
using System.Data.SqlClient;

namespace inventra.DAL
{
    public class StockDAL
    {
        public void StockIn(int productId, int quantity, string notes, int userId)
        {
            SqlParameter[] parameters = {
                new SqlParameter("@ProductId", productId),
                new SqlParameter("@Quantity", quantity),
                new SqlParameter("@Notes", string.IsNullOrWhiteSpace(notes) ? (object)DBNull.Value : notes.Trim()),
                new SqlParameter("@UserId", userId)
            };
            DbHelper.ExecuteNonQuery("dbo.sp_StockIn", parameters, isStoredProc: true);
        }

        public void StockOut(int productId, int quantity, string notes, int userId)
        {
            SqlParameter[] parameters = {
                new SqlParameter("@ProductId", productId),
                new SqlParameter("@Quantity", quantity),
                new SqlParameter("@Notes", string.IsNullOrWhiteSpace(notes) ? (object)DBNull.Value : notes.Trim()),
                new SqlParameter("@UserId", userId)
            };
            DbHelper.ExecuteNonQuery("dbo.sp_StockOut", parameters, isStoredProc: true);
        }

        public DataTable GetStockHistory(int? productId = null, string movementType = null)
        {
            SqlParameter[] parameters = {
                new SqlParameter("@ProductId", productId.HasValue && productId.Value > 0 ? (object)productId.Value : DBNull.Value),
                new SqlParameter("@MovementType", string.IsNullOrWhiteSpace(movementType) ? (object)DBNull.Value : movementType)
            };
            return DbHelper.ExecuteQuery("dbo.sp_GetStockHistory", parameters, isStoredProc: true);
        }

        public DataRow GetDashboardSummary()
        {
            DataTable dt = DbHelper.ExecuteQuery("dbo.sp_GetDashboardSummary", null, isStoredProc: true);
            return dt.Rows.Count > 0 ? dt.Rows[0] : null;
        }

        public DataTable GetLowStockProducts()
        {
            string sql = @"SELECT p.Id, p.SKU, p.Name, c.Name AS CategoryName, p.Quantity, p.LowStockThreshold
                           FROM dbo.Products p
                           INNER JOIN dbo.Categories c ON p.CategoryId = c.Id
                           WHERE p.IsActive = 1 AND p.Quantity <= p.LowStockThreshold
                           ORDER BY p.Quantity ASC";
            return DbHelper.ExecuteQuery(sql);
        }
    }
}