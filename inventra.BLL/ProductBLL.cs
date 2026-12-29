using System;
using System.Data;
using inventra.DAL;

namespace inventra.BLL
{
    public class ProductBLL
    {
        private readonly ProductDAL _productDal = new ProductDAL();

        public DataTable GetProducts(string search = null, int? categoryId = null)
        {
            return _productDal.GetProducts(search, categoryId);
        }

        public DataRow GetProductById(int id)
        {
            return id > 0 ? _productDal.GetProductById(id) : null;
        }

        public void AddProduct(string sku, string name, int categoryId, decimal unitPrice, int quantity, int lowStockThreshold)
        {
            if (string.IsNullOrWhiteSpace(sku))
                throw new ArgumentException("SKU is required.");
            if (string.IsNullOrWhiteSpace(name))
                throw new ArgumentException("Product name is required.");
            if (categoryId <= 0)
                throw new ArgumentException("Please select a category.");
            if (unitPrice < 0)
                throw new ArgumentException("Unit price cannot be negative.");
            if (quantity < 0)
                throw new ArgumentException("Initial quantity cannot be negative.");
            if (lowStockThreshold < 0)
                throw new ArgumentException("Low stock threshold cannot be negative.");

            string cleanSku = sku.Trim().ToUpper();
            if (_productDal.SkuExists(cleanSku))
                throw new InvalidOperationException($"SKU '{cleanSku}' already exists.");

            _productDal.InsertProduct(cleanSku, name.Trim(), categoryId, unitPrice, quantity, lowStockThreshold);
        }

        public void UpdateProduct(int id, string sku, string name, int categoryId, decimal unitPrice, int lowStockThreshold)
        {
            if (id <= 0)
                throw new ArgumentException("Invalid product ID.");
            if (string.IsNullOrWhiteSpace(sku))
                throw new ArgumentException("SKU is required.");
            if (string.IsNullOrWhiteSpace(name))
                throw new ArgumentException("Product name is required.");
            if (categoryId <= 0)
                throw new ArgumentException("Please select a category.");
            if (unitPrice < 0)
                throw new ArgumentException("Unit price cannot be negative.");
            if (lowStockThreshold < 0)
                throw new ArgumentException("Low stock threshold cannot be negative.");

            string cleanSku = sku.Trim().ToUpper();
            if (_productDal.SkuExists(cleanSku, id))
                throw new InvalidOperationException($"SKU '{cleanSku}' is already used by another product.");

            _productDal.UpdateProduct(id, cleanSku, name.Trim(), categoryId, unitPrice, lowStockThreshold);
        }

        public void DeleteProduct(int id)
        {
            if (id <= 0)
                throw new ArgumentException("Invalid product ID.");

            _productDal.SoftDeleteProduct(id);
        }
    }
}