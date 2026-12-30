using System;
using System.Collections.Generic;
using System.Data;
using System.Text;
using System.Web.Script.Serialization;
using System.Web.UI;
using inventra.BLL;

namespace inventra
{
    public partial class Reports : Page
    {
        private readonly SaleBLL _saleBll = new SaleBLL();

        protected string ChartLabelsJson { get; set; } = "[]";
        protected string ChartValuesJson { get; set; } = "[]";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null) { Response.Redirect("~/Login.aspx"); return; }

            if (!IsPostBack)
            {
                LoadReports();
            }
        }

        private void LoadReports()
        {
            DataRow summary = _saleBll.GetSalesSummary();
            if (summary != null)
            {
                lblOrders.Text = summary["TotalOrders"].ToString();
                lblUnitsSold.Text = summary["TotalUnitsSold"].ToString();
                lblRevenue.Text = Convert.ToDecimal(summary["TotalRevenue"]).ToString("N2");
            }

            DataTable valDt = _saleBll.GetCategoryValuation();
            gvValuation.DataSource = valDt;
            gvValuation.DataBind();

            var labels = new List<string>();
            var values = new List<decimal>();
            foreach (DataRow row in valDt.Rows)
            {
                labels.Add(row["CategoryName"].ToString());
                values.Add(Convert.ToDecimal(row["TotalValue"]));
            }

            var serializer = new JavaScriptSerializer();
            ChartLabelsJson = serializer.Serialize(labels);
            ChartValuesJson = serializer.Serialize(values);
        }

        protected void btnExportCsv_Click(object sender, EventArgs e)
        {
            DataTable dt = _saleBll.GetCategoryValuation();
            var sb = new StringBuilder();
            sb.AppendLine("Category,Products,TotalUnits,TotalValue");

            foreach (DataRow row in dt.Rows)
            {
                string cat = row["CategoryName"].ToString().Replace("\"", "\"\"");
                sb.AppendLine($"\"{cat}\",{row["ProductCount"]},{row["TotalUnits"]},{row["TotalValue"]}");
            }

            Response.Clear();
            Response.ContentType = "text/csv";
            Response.AddHeader("Content-Disposition", "attachment;filename=inventra_category_valuation.csv");
            Response.Write(sb.ToString());
            Response.End();
        }

        protected void gvValuation_PageIndexChanging(object sender, System.Web.UI.WebControls.GridViewPageEventArgs e)
        {
            gvValuation.PageIndex = e.NewPageIndex;
            LoadReports();
        }
    }
}