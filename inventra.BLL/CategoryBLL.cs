using System;
using System.Data;
using inventra.DAL;

namespace inventra.BLL
{
    public class CategoryBLL
    {
        private readonly CategoryDAL _categoryDal = new CategoryDAL();

        public DataTable GetCategories()
        {
            return _categoryDal.GetAllCategories();
        }

        public void AddCategory(string name, string description)
        {
            if (string.IsNullOrWhiteSpace(name))
                throw new ArgumentException("Category name is required.");

            _categoryDal.InsertCategory(name.Trim(), description?.Trim());
        }

        public void UpdateCategory(int id, string name, string description)
        {
            if (id <= 0)
                throw new ArgumentException("Invalid category ID.");
            if (string.IsNullOrWhiteSpace(name))
                throw new ArgumentException("Category name is required.");

            _categoryDal.UpdateCategory(id, name.Trim(), description?.Trim());
        }

        public void DeleteCategory(int id)
        {
            int activeProducts = _categoryDal.CountProductsInCategory(id);
            if (activeProducts > 0)
                throw new InvalidOperationException($"Cannot delete: {activeProducts} active product(s) belong to this category.");

            _categoryDal.DeleteCategory(id);
        }

        public DataRow GetCategoryById(int id)
        {
            return id > 0 ? _categoryDal.GetCategoryById(id) : null;
        }
    }
}