using System;
using System.Data;
using inventra.DAL;

namespace inventra.BLL
{
    public class SaleBLL
    {
        private readonly SaleDAL _saleDal = new SaleDAL();

        public string CreateSale(string customerName, int productId, int quantity, int userId, string notes)
        {
            if (productId <= 0) throw new ArgumentException("Please select a product.");
            if (quantity <= 0) throw new ArgumentException("Quantity must be greater than zero.");
            if (userId <= 0) throw new ArgumentException("Invalid user session.");

            string invoiceNo = $"INV-{DateTime.UtcNow:yyyyMMdd-HHmmss}-{new Random().Next(10, 99)}";
            _saleDal.RecordSale(invoiceNo, customerName, productId, quantity, userId, notes);
            return invoiceNo;
        }

        public DataTable GetSales(string search = null, DateTime? fromDate = null, DateTime? toDate = null)
            => _saleDal.GetSales(search, fromDate, toDate);

        public DataRow GetSalesSummary(DateTime? fromDate = null, DateTime? toDate = null)
            => _saleDal.GetSalesSummary(fromDate, toDate);

        public DataTable GetCategoryValuation()
            => _saleDal.GetCategoryValuation();
    }
}