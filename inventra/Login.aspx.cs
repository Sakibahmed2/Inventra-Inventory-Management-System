using System;
using System.Data;
using System.Web.UI;
using inventra.BLL;

namespace inventra
{
    public partial class Login : Page
    {
        private readonly UserBLL _userBll = new UserBLL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Session["UserId"] != null)
            {
                Response.Redirect("~/Default.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                DataRow user = _userBll.Authenticate(txtUsername.Text, txtPassword.Text);
                if (user != null)
                {
                    Session["UserId"] = user["Id"];
                    Session["Username"] = user["Username"].ToString();
                    Session["FullName"] = user["FullName"].ToString();
                    Session["Role"] = user["Role"].ToString();

                    Response.Redirect("~/Default.aspx");
                }
                else
                {
                    lblError.Text = "Invalid username or password.";
                    lblError.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblError.Text = "Login error: " + ex.Message;
                lblError.Visible = true;
            }
        }
    }
}