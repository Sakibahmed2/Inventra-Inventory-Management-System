using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using inventra.BLL;

namespace inventra
{
    public partial class Categories : Page
    {
        private readonly CategoryBLL _categoryBll = new CategoryBLL();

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

            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        private void BindGrid()
        {
            gvCategories.DataSource = _categoryBll.GetCategories();
            gvCategories.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrEmpty(hfCategoryId.Value))
                {
                    _categoryBll.AddCategory(txtName.Text, txtDescription.Text);
                    ShowMessage("Category added successfully.", "alert alert-success");
                }
                else
                {
                    int id = Convert.ToInt32(hfCategoryId.Value);
                    _categoryBll.UpdateCategory(id, txtName.Text, txtDescription.Text);
                    ShowMessage("Category updated successfully.", "alert alert-success");
                }

                ResetForm();
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage(ex.Message, "alert alert-danger");
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ResetForm();
        }

        protected void gvCategories_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "EditCat")
                {
                    int rowIndex = Convert.ToInt32(e.CommandArgument);
                    GridViewRow row = gvCategories.Rows[rowIndex];

                    hfCategoryId.Value = gvCategories.DataKeys[rowIndex].Value.ToString();
                    txtName.Text = Server.HtmlDecode(row.Cells[1].Text);
                    txtDescription.Text = Server.HtmlDecode(row.Cells[2].Text).Trim();
                    lblFormTitle.Text = "Edit Category";
                    btnSave.Text = "Update";
                    btnCancel.Visible = true;
                }
                else if (e.CommandName == "DeleteCat")
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    _categoryBll.DeleteCategory(id);
                    ShowMessage("Category deleted.", "alert alert-success");
                    BindGrid();
                }
            }
            catch (Exception ex)
            {
                ShowMessage(ex.Message, "alert alert-danger");
            }
        }

        private void ResetForm()
        {
            hfCategoryId.Value = string.Empty;
            txtName.Text = string.Empty;
            txtDescription.Text = string.Empty;
            lblFormTitle.Text = "Add New Category";
            btnSave.Text = "Save";
            btnCancel.Visible = false;
        }

        private void ShowMessage(string message, string cssClass)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = cssClass + " d-block py-2";
            lblMessage.Visible = true;
        }
    }
}