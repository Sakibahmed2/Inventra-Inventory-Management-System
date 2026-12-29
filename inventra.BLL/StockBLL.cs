using System;
using System.Data;
using inventra.DAL;

namespace inventra.BLL
{
    public class StockBLL
    {
        private readonly StockDAL _stockDal = new StockDAL();

        public void RecordMovement(int productId, string movementType, int quantity, string notes, int userId)
        {
            if (productId <= 0)
                throw new ArgumentException("Please select a product.");
            if (quantity <= 0)
                throw new ArgumentException("Quantity must be greater than zero.");
            if (userId <= 0)
                throw new ArgumentException("Invalid user session. Please log in again.");

            if (movementType == "IN")
                _stockDal.StockIn(productId, quantity, notes, userId);
            else if (movementType == "OUT")
                _stockDal.StockOut(productId, quantity, notes, userId);
            else
                throw new ArgumentException("Invalid movement type.");
        }

        public DataTable GetStockHistory(int? productId = null, string movementType = null)
        {
            return _stockDal.GetStockHistory(productId, movementType);
        }

        public DataRow GetDashboardSummary()
        {
            return _stockDal.GetDashboardSummary();
        }

        public DataTable GetLowStockProducts()
        {
            return _stockDal.GetLowStockProducts();
        }
    }
}