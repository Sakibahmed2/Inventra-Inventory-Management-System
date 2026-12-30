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

            lblUserBadge.Text = fullName;
            lblRoleBadge.Text = role;
            litDropdownName.Text = fullName;
            litDropdownRole.Text = role;
            litAvatar.Text = fullName.Length > 0 ? fullName.Substring(0, 1).ToUpper() : "U";

            navCategories.Visible = string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase);
            navUsers.Visible = string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase);

            HighlightActiveNav();
        }

        private void HighlightActiveNav()
        {
            string path = Request.AppRelativeCurrentExecutionFilePath?.ToLowerInvariant() ?? "";

            if (path.Contains("default.aspx")) lnkDashboard.Attributes["class"] += " active";
            else if (path.Contains("product")) lnkProducts.Attributes["class"] += " active";
            else if (path.Contains("categor")) lnkCategories.Attributes["class"] += " active";
            else if (path.Contains("stockentry")) lnkStockEntry.Attributes["class"] += " active";
            else if (path.Contains("stockhistory")) lnkStockHistory.Attributes["class"] += " active";
            else if (path.Contains("sale")) lnkSales.Attributes["class"] += " active";
            else if (path.Contains("report")) lnkReports.Attributes["class"] += " active";
            else if (path.Contains("user")) lnkUsers.Attributes["class"] += " active";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }
    }
}