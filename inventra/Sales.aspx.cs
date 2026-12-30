using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using inventra.BLL;

namespace inventra
{
    public partial class Sales : Page
    {
        private readonly SaleBLL _saleBll = new SaleBLL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null) { Response.Redirect("~/Login.aspx"); return; }

            if (!IsPostBack)
            {
                if (Session["FlashMessage"] != null)
                {
                    lblMessage.Text = Session["FlashMessage"].ToString();
                    lblMessage.CssClass = "alert alert-success d-block py-2";
                    lblMessage.Visible = true;
                    Session.Remove("FlashMessage");
                }
                BindGrid();
            }
        }

        private void BindGrid()
        {
            DateTime? from = DateTime.TryParse(txtFromDate.Text, out DateTime f) ? f : (DateTime?)null;
            DateTime? to = DateTime.TryParse(txtToDate.Text, out DateTime t) ? t : (DateTime?)null;

            gvSales.DataSource = _saleBll.GetSales(txtSearch.Text, from, to);
            gvSales.DataBind();
        }

        protected void btnFilter_Click(object sender, EventArgs e) { gvSales.PageIndex = 0; BindGrid(); }
        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = txtFromDate.Text = txtToDate.Text = string.Empty;
            gvSales.PageIndex = 0;
            BindGrid();
        }
        protected void gvSales_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvSales.PageIndex = e.NewPageIndex;
            BindGrid();
        }
    }
}