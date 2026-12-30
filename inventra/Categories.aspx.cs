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
                if (Session["FlashMessage"] != null)
                {
                    ShowMessage(Session["FlashMessage"].ToString(), "alert alert-success");
                    Session.Remove("FlashMessage");
                }
                BindGrid();
            }
        }

        private void BindGrid()
        {
            gvCategories.DataSource = _categoryBll.GetCategories();
            gvCategories.DataBind();
        }

        protected void gvCategories_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteCat")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    _categoryBll.DeleteCategory(id);
                    ShowMessage("Category deleted.", "alert alert-success");
                    BindGrid();
                }
                catch (Exception ex)
                {
                    ShowMessage(ex.Message, "alert alert-danger");
                }
            }
        }

        private void ShowMessage(string message, string cssClass)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = cssClass + " d-block py-2";
            lblMessage.Visible = true;
        }

        protected void gvCategories_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvCategories.PageIndex = e.NewPageIndex;
            BindGrid();
        }
    }
}