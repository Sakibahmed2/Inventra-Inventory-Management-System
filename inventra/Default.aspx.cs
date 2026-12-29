using System;
using System.Data;
using System.Web.UI;
using inventra.BLL;

namespace inventra
{
    public partial class _Default : Page
    {
        private readonly StockBLL _stockBll = new StockBLL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadDashboard();
            }
        }

        private void LoadDashboard()
        {
            DataRow summary = _stockBll.GetDashboardSummary();
            if (summary != null)
            {
                lblTotalProducts.Text = summary["TotalProducts"].ToString();
                lblTotalUnits.Text = summary["TotalStockUnits"].ToString();
                lblTotalValue.Text = Convert.ToDecimal(summary["TotalInventoryValue"]).ToString("N2");
                lblLowStockCount.Text = summary["LowStockCount"].ToString();
            }

            gvLowStock.DataSource = _stockBll.GetLowStockProducts();
            gvLowStock.DataBind();
        }
    }
}