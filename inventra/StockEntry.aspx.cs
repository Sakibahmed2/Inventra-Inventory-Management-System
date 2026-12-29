using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using inventra.BLL;

namespace inventra
{
    public partial class StockEntry : Page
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
                BindProducts();
            }
        }

        private void BindProducts()
        {
            DataTable dt = _productBll.GetProducts();
            ddlProduct.Items.Clear();
            ddlProduct.Items.Add(new ListItem("-- Select Product --", "0"));

            foreach (DataRow row in dt.Rows)
            {
                string label = $"{row["SKU"]} — {row["Name"]} (In Stock: {row["Quantity"]})";
                ddlProduct.Items.Add(new ListItem(label, row["Id"].ToString()));
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                int productId = Convert.ToInt32(ddlProduct.SelectedValue);
                string type = ddlMovementType.SelectedValue;
                int qty = string.IsNullOrWhiteSpace(txtQuantity.Text) ? 0 : Convert.ToInt32(txtQuantity.Text);
                int userId = Convert.ToInt32(Session["UserId"]);

                _stockBll.RecordMovement(productId, type, qty, txtNotes.Text, userId);

                lblMessage.Text = $"Stock {type} recorded successfully ({qty} units).";
                lblMessage.CssClass = "alert alert-success d-block py-2";
                lblMessage.Visible = true;

                txtQuantity.Text = string.Empty;
                txtNotes.Text = string.Empty;
                BindProducts();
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