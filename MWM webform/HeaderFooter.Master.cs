using System;
using System.Web;
using System.Web.UI;

namespace MWM_webform
{
    public partial class HeaderFooter : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string username = Session["Username"] as string;
                string role = Session["UserRole"] as string;

                if (!string.IsNullOrEmpty(username))
                {
                    // User is logged in
                    phUserMenu.Visible = true;
                    phLogin.Visible = false;
                    phProfile.Visible= true;
                    phCart.Visible = true;

                    // Capitalize first letter of username
                    lblUsername.Text = char.ToUpper(username[0]) + username.Substring(1).ToLower();

                    // Show Dashboard link only for Admin
                    phAdminDashboard.Visible = string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase);
                    phProfile.Visible = !string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase);
                    phCart.Visible = !string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase);
                }
                else
                {
                    // Not logged in
                    phUserMenu.Visible = false;
                    phLogin.Visible = true;
                    lblUsername.Text = string.Empty;
                    phAdminDashboard.Visible = false;
                    phProfile.Visible= false;
                    phCart.Visible = false;
                }
            }
        }
    }
}

