using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.Security;
using System.Web.UI;
using System.Diagnostics;

namespace MWM_webform.Account
{
    public partial class LoginForm : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Visible = false;
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string usernameOrEmail = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (usernameOrEmail == "admin" && password == "admin222")
            {
                Session["Username"] = "admin";
                Session["UserRole"] = "Admin";
                FormsAuthentication.SetAuthCookie("admin", false);
                Response.Redirect("~/Admin_pages/AdminDashboard.aspx");
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                try
                {
                    connection.Open();

                    string query = "SELECT UserID, Username FROM Users WHERE (Username = @UsernameOrEmail OR Email = @UsernameOrEmail) AND Password = @Password";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@UsernameOrEmail", usernameOrEmail);
                        command.Parameters.AddWithValue("@Password", password);

                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                int userId = reader.GetInt32(0);
                                string username = reader.GetString(1);

                                Session["UserID"] = userId;
                                Session["Username"] = username;
                                FormsAuthentication.SetAuthCookie(username, false);

                                Response.Redirect("/");
                            }
                            else
                            {
                                ShowErrorMessage("Invalid Username/email or Password.");
                            }
                        }

                    }

                }
                catch (Exception ex)
                {
                    ShowErrorMessage("An error occurred during login. Please try again.");
                    System.Diagnostics.Debug.WriteLine("Login Error: " + ex.ToString());
                }
            }
        }


private void ShowErrorMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "message error-message";
            lblMessage.Visible = true;
        }
    }
}
