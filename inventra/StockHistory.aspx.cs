using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using inventra.BLL;

namespace inventra
{
    public partial class StockHistory : Page
    {
        private readonly StockBLL _stockBll = new StockBLL();
        private readonly ProductBLL _productBll = new ProductBLL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindProductFilter();
                BindGrid();
            }
        }

        private void BindProductFilter()
        {
            ddlFilterProduct.DataSource = _productBll.GetProducts();
            ddlFilterProduct.DataTextField = "Name";
            ddlFilterProduct.DataValueField = "Id";
            ddlFilterProduct.DataBind();
            ddlFilterProduct.Items.Insert(0, new ListItem("All Products", "0"));
        }

        private void BindGrid()
        {
            int? productId = Convert.ToInt32(ddlFilterProduct.SelectedValue) > 0
                ? Convert.ToInt32(ddlFilterProduct.SelectedValue)
                : (int?)null;
            string type = ddlFilterType.SelectedValue;

            gvHistory.DataSource = _stockBll.GetStockHistory(productId, type);
            gvHistory.DataBind();
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            gvHistory.PageIndex = 0;
            BindGrid();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlFilterProduct.SelectedIndex = 0;
            ddlFilterType.SelectedIndex = 0;
            gvHistory.PageIndex = 0;
            BindGrid();
        }

        protected void gvHistory_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvHistory.PageIndex = e.NewPageIndex;
            BindGrid();
        }


    }
}