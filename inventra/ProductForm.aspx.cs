using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using inventra.BLL;

namespace inventra
{
    public partial class ProductForm : Page
    {
        private readonly ProductBLL _productBll = new ProductBLL();
        private readonly CategoryBLL _categoryBll = new CategoryBLL();
        private int ProductId => int.TryParse(Request.QueryString["id"], out int id) ? id : 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindCategories();
                if (ProductId > 0)
                {
                    LoadProduct(ProductId);
                }
            }
        }

        private void BindCategories()
        {
            ddlCategory.DataSource = _categoryBll.GetCategories();
            ddlCategory.DataTextField = "Name";
            ddlCategory.DataValueField = "Id";
            ddlCategory.DataBind();
            ddlCategory.Items.Insert(0, new ListItem("-- Select Category --", "0"));
        }

        private void LoadProduct(int id)
        {
            DataRow row = _productBll.GetProductById(id);
            if (row == null)
            {
                Response.Redirect("~/Products.aspx");
                return;
            }

            lblTitle.Text = "Edit Product";
            btnSave.Text = "Update Product";
            txtSku.Text = row["SKU"].ToString();
            txtName.Text = row["Name"].ToString();
            ddlCategory.SelectedValue = row["CategoryId"].ToString();
            txtPrice.Text = Convert.ToDecimal(row["UnitPrice"]).ToString("0.00");
            txtQuantity.Text = row["Quantity"].ToString();
            txtQuantity.Enabled = false;
            lblQtyNote.Visible = true;
            txtLowStock.Text = row["LowStockThreshold"].ToString();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                int categoryId = Convert.ToInt32(ddlCategory.SelectedValue);
                decimal unitPrice = string.IsNullOrWhiteSpace(txtPrice.Text) ? -1 : Convert.ToDecimal(txtPrice.Text);
                int lowStock = string.IsNullOrWhiteSpace(txtLowStock.Text) ? 5 : Convert.ToInt32(txtLowStock.Text);

                if (ProductId > 0)
                {
                    _productBll.UpdateProduct(ProductId, txtSku.Text, txtName.Text, categoryId, unitPrice, lowStock);
                    Session["FlashMessage"] = "Product updated successfully.";
                }
                else
                {
                    int qty = string.IsNullOrWhiteSpace(txtQuantity.Text) ? 0 : Convert.ToInt32(txtQuantity.Text);
                    _productBll.AddProduct(txtSku.Text, txtName.Text, categoryId, unitPrice, qty, lowStock);
                    Session["FlashMessage"] = "Product added successfully.";
                }

                Response.Redirect("~/Products.aspx");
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