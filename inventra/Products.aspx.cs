using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using inventra.BLL;

namespace inventra
{
    public partial class Products : Page
    {
        private readonly ProductBLL _productBll = new ProductBLL();
        private readonly CategoryBLL _categoryBll = new CategoryBLL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                if (Session["FlashMessage"] != null)
                {
                    ShowMessage(Session["FlashMessage"].ToString(), "alert alert-success");
                    Session.Remove("FlashMessage");
                }
                BindCategoryFilter();
                BindGrid();
            }
        }

        private void BindCategoryFilter()
        {
            ddlFilterCategory.DataSource = _categoryBll.GetCategories();
            ddlFilterCategory.DataTextField = "Name";
            ddlFilterCategory.DataValueField = "Id";
            ddlFilterCategory.DataBind();
            ddlFilterCategory.Items.Insert(0, new ListItem("All Categories", "0"));
        }

        private void BindGrid()
        {
            int? catId = Convert.ToInt32(ddlFilterCategory.SelectedValue) > 0
                ? Convert.ToInt32(ddlFilterCategory.SelectedValue)
                : (int?)null;

            gvProducts.DataSource = _productBll.GetProducts(txtSearch.Text, catId);
            gvProducts.DataBind();
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            gvProducts.PageIndex = 0;
            BindGrid();
        }

        protected void btnClearFilter_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            ddlFilterCategory.SelectedIndex = 0;
            gvProducts.PageIndex = 0;
            BindGrid();
        }

        protected void gvProducts_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvProducts.PageIndex = e.NewPageIndex;
            BindGrid();
        }

        protected void gvProducts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteProd")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    _productBll.DeleteProduct(id);
                    ShowMessage("Product deleted.", "alert alert-success");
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
    }
}