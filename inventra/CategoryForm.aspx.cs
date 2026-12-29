using System;
using System.Data;
using System.Web.UI;
using inventra.BLL;

namespace inventra
{
    public partial class CategoryForm : Page
    {
        private readonly CategoryBLL _categoryBll = new CategoryBLL();
        private int CategoryId => int.TryParse(Request.QueryString["id"], out int id) ? id : 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }
            if (!string.Equals(Session["Role"]?.ToString(), "Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Default.aspx");
                return;
            }

            if (!IsPostBack && CategoryId > 0)
            {
                LoadCategory(CategoryId);
            }
        }

        private void LoadCategory(int id)
        {
            DataRow row = _categoryBll.GetCategoryById(id);
            if (row == null)
            {
                Response.Redirect("~/Categories.aspx");
                return;
            }

            lblTitle.Text = "Edit Category";
            btnSave.Text = "Update Category";
            txtName.Text = row["Name"].ToString();
            txtDescription.Text = row["Description"] == DBNull.Value ? string.Empty : row["Description"].ToString();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                if (CategoryId > 0)
                {
                    _categoryBll.UpdateCategory(CategoryId, txtName.Text, txtDescription.Text);
                    Session["FlashMessage"] = "Category updated successfully.";
                }
                else
                {
                    _categoryBll.AddCategory(txtName.Text, txtDescription.Text);
                    Session["FlashMessage"] = "Category added successfully.";
                }

                Response.Redirect("~/Categories.aspx");
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
                lblMessage.CssClass = "alert alert-danger d-block py-2";
                lblMessage.Visible = true;
            }
        }
    }
}