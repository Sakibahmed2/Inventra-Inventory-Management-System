using System;
using System.Data;
using System.Web.UI;
using inventra.BLL;

namespace inventra
{
    public partial class UserForm : Page
    {
        private readonly UserBLL _userBll = new UserBLL();
        private int TargetUserId => int.TryParse(Request.QueryString["id"], out int id) ? id : 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null) { Response.Redirect("~/Login.aspx"); return; }
            if (!string.Equals(Session["Role"]?.ToString(), "Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Default.aspx");
                return;
            }

            if (!IsPostBack && TargetUserId > 0)
            {
                DataRow row = _userBll.GetUserById(TargetUserId);
                if (row == null) { Response.Redirect("~/Users.aspx"); return; }

                lblTitle.Text = "Edit User";
                btnSave.Text = "Update User";
                txtUsername.Text = row["Username"].ToString();
                txtUsername.Enabled = false;
                txtFullName.Text = row["FullName"].ToString();
                ddlRole.SelectedValue = row["Role"].ToString();
                chkIsActive.Checked = Convert.ToBoolean(row["IsActive"]);
                lblPasswordLabel.Text = "Reset Password (Optional)";
                lblPwHint.Visible = true;
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                if (TargetUserId > 0)
                {
                    _userBll.UpdateUser(TargetUserId, txtFullName.Text, ddlRole.SelectedValue, chkIsActive.Checked, txtPassword.Text);
                    Session["FlashMessage"] = "User updated successfully.";
                }
                else
                {
                    _userBll.AddUser(txtUsername.Text, txtPassword.Text, txtFullName.Text, ddlRole.SelectedValue, chkIsActive.Checked);
                    Session["FlashMessage"] = "User created successfully.";
                }
                Response.Redirect("~/Users.aspx");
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