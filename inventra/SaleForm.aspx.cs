using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using inventra.BLL;

namespace inventra
{
    public partial class SaleForm : Page
    {
        private readonly SaleBLL _saleBll = new SaleBLL();
        private readonly ProductBLL _productBll = new ProductBLL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null) { Response.Redirect("~/Login.aspx"); return; }

            if (!IsPostBack)
            {
                DataTable dt = _productBll.GetProducts();
                ddlProduct.Items.Clear();
                ddlProduct.Items.Add(new ListItem("-- Select Product --", "0"));
                foreach (DataRow row in dt.Rows)
                {
                    string text = $"{row["SKU"]} — {row["Name"]} (${Convert.ToDecimal(row["UnitPrice"]):N2} | Stock: {row["Quantity"]})";
                    ddlProduct.Items.Add(new ListItem(text, row["Id"].ToString()));
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                int productId = Convert.ToInt32(ddlProduct.SelectedValue);
                int qty = string.IsNullOrWhiteSpace(txtQuantity.Text) ? 0 : Convert.ToInt32(txtQuantity.Text);
                int userId = Convert.ToInt32(Session["UserId"]);

                string invoiceNo = _saleBll.CreateSale(txtCustomer.Text, productId, qty, userId, txtNotes.Text);
                Session["FlashMessage"] = $"Sale {invoiceNo} completed successfully.";
                Response.Redirect("~/Sales.aspx");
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