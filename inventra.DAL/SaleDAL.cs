using System;
using System.Data;
using System.Data.SqlClient;

namespace inventra.DAL
{
    public class SaleDAL
    {
        public void RecordSale(string invoiceNo, string customerName, int productId, int quantity, int userId, string notes)
        {
            SqlParameter[] parameters = {
                new SqlParameter("@InvoiceNo", invoiceNo),
                new SqlParameter("@CustomerName", string.IsNullOrWhiteSpace(customerName) ? (object)DBNull.Value : customerName.Trim()),
                new SqlParameter("@ProductId", productId),
                new SqlParameter("@Quantity", quantity),
                new SqlParameter("@SoldByUserId", userId),
                new SqlParameter("@Notes", string.IsNullOrWhiteSpace(notes) ? (object)DBNull.Value : notes.Trim())
            };
            DbHelper.ExecuteNonQuery("dbo.sp_RecordSale", parameters, isStoredProc: true);
        }

        public DataTable GetSales(string search = null, DateTime? fromDate = null, DateTime? toDate = null)
        {
            string sql = @"SELECT s.Id, s.InvoiceNo, s.CustomerName, p.SKU, p.Name AS ProductName,
                                  s.Quantity, s.UnitPrice, s.TotalAmount, u.FullName AS SoldBy, s.Notes, s.SaleDate
                           FROM dbo.Sales s
                           INNER JOIN dbo.Products p ON s.ProductId = p.Id
                           INNER JOIN dbo.Users u ON s.SoldByUserId = u.Id
                           WHERE (@Search IS NULL OR s.InvoiceNo LIKE '%' + @Search + '%' OR s.CustomerName LIKE '%' + @Search + '%' OR p.Name LIKE '%' + @Search + '%')
                             AND (@FromDate IS NULL OR CAST(s.SaleDate AS DATE) >= @FromDate)
                             AND (@ToDate IS NULL OR CAST(s.SaleDate AS DATE) <= @ToDate)
                           ORDER BY s.SaleDate DESC, s.Id DESC";

            SqlParameter[] parameters = {
                new SqlParameter("@Search", string.IsNullOrWhiteSpace(search) ? (object)DBNull.Value : search.Trim()),
                new SqlParameter("@FromDate", fromDate.HasValue ? (object)fromDate.Value.Date : DBNull.Value),
                new SqlParameter("@ToDate", toDate.HasValue ? (object)toDate.Value.Date : DBNull.Value)
            };
            return DbHelper.ExecuteQuery(sql, parameters);
        }

        public DataRow GetSalesSummary(DateTime? fromDate = null, DateTime? toDate = null)
        {
            SqlParameter[] parameters = {
                new SqlParameter("@FromDate", fromDate.HasValue ? (object)fromDate.Value.Date : DBNull.Value),
                new SqlParameter("@ToDate", toDate.HasValue ? (object)toDate.Value.Date : DBNull.Value)
            };
            DataTable dt = DbHelper.ExecuteQuery("dbo.sp_GetSalesSummary", parameters, isStoredProc: true);
            return dt.Rows.Count > 0 ? dt.Rows[0] : null;
        }

        public DataTable GetCategoryValuation()
        {
            return DbHelper.ExecuteQuery("dbo.sp_GetCategoryValuation", null, isStoredProc: true);
        }
    }
}