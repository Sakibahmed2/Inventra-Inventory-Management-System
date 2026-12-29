using System;
using System.Data;
using System.Web.UI;
using inventra.BLL;

namespace inventra
{
    public partial class _Default : Page
    {
        private readonly StockBLL _stockBll = new StockBLL();

        protected int ChartStockIn { get; set; }
        protected int ChartStockOut { get; set; }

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
                lblTotalCategories.Text = summary["TotalCategories"].ToString();
                lblTotalUnits.Text = summary["TotalStockUnits"].ToString();
                lblTotalValue.Text = Convert.ToDecimal(summary["TotalInventoryValue"]).ToString("N2");
                lblLowStockCount.Text = summary["LowStockCount"].ToString();
            }

            gvLowStock.DataSource = _stockBll.GetLowStockProducts();
            gvLowStock.DataBind();

            DataTable history = _stockBll.GetStockHistory();
            int totalIn = 0;
            int totalOut = 0;
            DataTable recent = history.Clone();

            for (int i = 0; i < history.Rows.Count; i++)
            {
                DataRow row = history.Rows[i];
                string type = row["MovementType"].ToString();
                int qty = Convert.ToInt32(row["Quantity"]);

                if (type == "IN") totalIn += qty;
                else if (type == "OUT") totalOut += qty;

                if (i < 5) recent.ImportRow(row);
            }

            ChartStockIn = totalIn;
            ChartStockOut = totalOut;

            gvRecentMovements.DataSource = recent;
            gvRecentMovements.DataBind();
        }
    }
}