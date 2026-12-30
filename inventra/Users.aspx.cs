using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using inventra.BLL;

namespace inventra
{
    public partial class Users : Page
    {
        private readonly UserBLL _userBll = new UserBLL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null) { Response.Redirect("~/Login.aspx"); return; }
            if (!string.Equals(Session["Role"]?.ToString(), "Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Default.aspx");
                return;
            }

            if (!IsPostBack)
            {
                if (Session["FlashMessage"] != null)
                {
                    ShowMessage(Session["FlashMessage"].ToString(), "alert alert-success");
                    Session.Remove("FlashMessage");
                }
                BindGrid();
            }
        }

        private void BindGrid()
        {
            gvUsers.DataSource = _userBll.GetAllUsers();
            gvUsers.DataBind();
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(e.CommandArgument);
                int currentUserId = Convert.ToInt32(Session["UserId"]);

                if (e.CommandName == "Deactivate")
                {
                    _userBll.SetUserStatus(id, false, currentUserId);
                    ShowMessage("User deactivated.", "alert alert-success");
                }
                else if (e.CommandName == "Activate")
                {
                    _userBll.SetUserStatus(id, true, currentUserId);
                    ShowMessage("User activated.", "alert alert-success");
                }
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage(ex.Message, "alert alert-danger");
            }
        }

        private void ShowMessage(string msg, string css)
        {
            lblMessage.Text = msg;
            lblMessage.CssClass = css + " d-block py-2";
            lblMessage.Visible = true;
        }

        protected void gvUsers_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvUsers.PageIndex = e.NewPageIndex;
            BindGrid();
        }
    }
}