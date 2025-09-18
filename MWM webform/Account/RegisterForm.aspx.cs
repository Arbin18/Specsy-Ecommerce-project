using System;
using System.Data.SqlClient;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web.UI;

namespace MWM_webform.Account
{
    public partial class RegisterForm : System.Web.UI.Page
    {
        protected void btnSignup_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return; // Client-side validation failed
            }

            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();
            string email = txtEmail.Text.Trim();
            string fullName = txtFullName.Text.Trim();
            string phoneNumber = txtPhoneNumber.Text.Trim();

            // Server-side validation
            if (string.IsNullOrEmpty(username) || username.Length < 4 || username.Length > 20 || !Regex.IsMatch(username, @"^[a-zA-Z0-9]+$"))
            {
                ShowErrorMessage("Username must be 4-20 alphanumeric characters");
                return;
            }

            if (string.IsNullOrEmpty(password) || password.Length < 6 || password.Length > 20)
            {
                ShowErrorMessage("Password must be 6-20 characters");
                return;
            }

            if (string.IsNullOrEmpty(email) || !Regex.IsMatch(email, @"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"))
            {
                ShowErrorMessage("Please enter a valid email address");
                return;
            }

            if (string.IsNullOrEmpty(fullName) || fullName.Length < 2 || fullName.Length > 50 || !Regex.IsMatch(fullName, @"^[a-zA-Z ]+$"))
            {
                ShowErrorMessage("Full name must be 2-50 letters and spaces only");
                return;
            }

            if (string.IsNullOrEmpty(phoneNumber) || phoneNumber.Length != 10 || !Regex.IsMatch(phoneNumber, @"^\d+$"))
            {
                ShowErrorMessage("Phone number must be 10 digits");
                return;
            }

            // Connection string from Web.config
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                try
                {
                    connection.Open();
                    string query = "INSERT INTO Users (Username, Password, Email, FullName, PhoneNumber) VALUES (@Username, @Password, @Email, @FullName, @PhoneNumber)";
                    SqlCommand command = new SqlCommand(query, connection);
                    command.Parameters.AddWithValue("@Username", username);
                    command.Parameters.AddWithValue("@Password", password);
                    command.Parameters.AddWithValue("@Email", email);
                    command.Parameters.AddWithValue("@FullName", fullName);
                    command.Parameters.AddWithValue("@PhoneNumber", phoneNumber);

                    int rowsAffected = command.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        lblMessage.Text = "Signup successful!";
                        lblMessage.CssClass = "message success";
                        lblMessage.Visible = true;
                        
                        Response.Redirect("LoginForm.aspx");
                    }
                    else
                    {
                        ShowErrorMessage("Signup failed. Please try again.");
                    }
                }
                catch (Exception ex)
                {
                    ShowErrorMessage("Error: " + ex.Message);
                    // Log the full exception details for debugging
                    System.Diagnostics.Debug.WriteLine("Exception: " + ex.ToString());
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