using System;
using System.Web.UI;

namespace inventra
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            string fullName = Session["FullName"]?.ToString() ?? "User";
            string role = Session["Role"]?.ToString() ?? "Staff";

            lblUserBadge.Text = $"{fullName} ({role})";
            navCategories.Visible = string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase);
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }
    }
}