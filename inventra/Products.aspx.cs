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
                BindCategoryDropdowns();
                BindGrid();
            }
        }

        private void BindCategoryDropdowns()
        {
            var categories = _categoryBll.GetCategories();

            ddlCategory.DataSource = categories;
            ddlCategory.DataTextField = "Name";
            ddlCategory.DataValueField = "Id";
            ddlCategory.DataBind();
            ddlCategory.Items.Insert(0, new ListItem("-- Select --", "0"));

            ddlFilterCategory.DataSource = categories;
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

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                int categoryId = Convert.ToInt32(ddlCategory.SelectedValue);
                decimal unitPrice = string.IsNullOrWhiteSpace(txtPrice.Text) ? -1 : Convert.ToDecimal(txtPrice.Text);
                int lowStock = string.IsNullOrWhiteSpace(txtLowStock.Text) ? 5 : Convert.ToInt32(txtLowStock.Text);

                if (string.IsNullOrEmpty(hfProductId.Value))
                {
                    int qty = string.IsNullOrWhiteSpace(txtQuantity.Text) ? 0 : Convert.ToInt32(txtQuantity.Text);
                    _productBll.AddProduct(txtSku.Text, txtName.Text, categoryId, unitPrice, qty, lowStock);
                    ShowMessage("Product added successfully.", "alert alert-success");
                }
                else
                {
                    int id = Convert.ToInt32(hfProductId.Value);
                    _productBll.UpdateProduct(id, txtSku.Text, txtName.Text, categoryId, unitPrice, lowStock);
                    ShowMessage("Product updated successfully.", "alert alert-success");
                }

                ResetForm();
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage(ex.Message, "alert alert-danger");
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ResetForm();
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
            try
            {
                if (e.CommandName == "EditProd")
                {
                    int rowIndex = Convert.ToInt32(e.CommandArgument);
                    GridViewRow row = gvProducts.Rows[rowIndex];

                    hfProductId.Value = gvProducts.DataKeys[rowIndex]["Id"].ToString();
                    ddlCategory.SelectedValue = gvProducts.DataKeys[rowIndex]["CategoryId"].ToString();
                    txtSku.Text = Server.HtmlDecode(row.Cells[0].Text);
                    txtName.Text = Server.HtmlDecode(row.Cells[1].Text);
                    txtPrice.Text = row.Cells[3].Text.Replace(",", "");
                    txtQuantity.Text = row.Cells[4].Text;
                    txtQuantity.Enabled = false;
                    txtLowStock.Text = row.Cells[5].Text;

                    lblFormTitle.Text = "Edit Product (Stock Qty managed via Stock Entry in M3)";
                    btnSave.Text = "Update Product";
                    btnCancel.Visible = true;
                }
                else if (e.CommandName == "DeleteProd")
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    _productBll.DeleteProduct(id);
                    ShowMessage("Product deleted.", "alert alert-success");
                    BindGrid();
                }
            }
            catch (Exception ex)
            {
                ShowMessage(ex.Message, "alert alert-danger");
            }
        }

        private void ResetForm()
        {
            hfProductId.Value = string.Empty;
            txtSku.Text = string.Empty;
            txtName.Text = string.Empty;
            ddlCategory.SelectedIndex = 0;
            txtPrice.Text = string.Empty;
            txtQuantity.Text = "0";
            txtQuantity.Enabled = true;
            txtLowStock.Text = "5";
            lblFormTitle.Text = "Add New Product";
            btnSave.Text = "Save Product";
            btnCancel.Visible = false;
        }

        private void ShowMessage(string message, string cssClass)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = cssClass + " d-block py-2";
            lblMessage.Visible = true;
        }
    }
}