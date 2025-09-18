using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MWM_webform.Member_pages
{
    public partial class OrderConfirmation : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("~/Account/LoginForm.aspx?returnUrl=" + Server.UrlEncode(Request.Url.ToString()));
                    return;
                }

                if (Session["OrderID"] == null)
                {
                    // No order in session, redirect to appropriate page
                    Response.Redirect("~/Public_pages/ProductList.aspx");
                    return;
                }

                LoadOrderDetails();
            }
        }

        private void LoadOrderDetails()
        {
            int orderId = Convert.ToInt32(Session["OrderID"]);
            int userId = Convert.ToInt32(Session["UserID"]);

            string connectionString = ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT 
                        o.OrderID, 
                        o.OrderDate, 
                        o.TotalAmount,
                        o.Status,
                        u.Email
                    FROM 
                        Orders o
                    INNER JOIN 
                        Users u ON o.UserID = u.UserID
                    WHERE 
                        o.OrderID = @OrderID AND o.UserID = @UserID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@OrderID", orderId);
                cmd.Parameters.AddWithValue("@UserID", userId);

                try
                {
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        // Display order information
                        lblOrderId.Text = $"#{reader["OrderID"].ToString()}";
                        lblOrderDate.Text = Convert.ToDateTime(reader["OrderDate"]).ToString("MMMM dd, yyyy hh:mm tt");
                        lblOrderTotal.Text = Convert.ToDecimal(reader["TotalAmount"]).ToString("C");

                        // Send confirmation email (in production, this should be queued)
                        string email = reader["Email"].ToString();
                        SendConfirmationEmail(orderId, email);
                    }
                    else
                    {
                        // Order not found for this user
                        Response.Redirect("~/Public_pages/ProductList.aspx");
                    }
                }
                catch (Exception ex)
                {
                    // Log error
                    System.Diagnostics.EventLog.WriteEntry(
                        "Application",
                        $"Error loading order details: {ex.Message}\nStack Trace: {ex.StackTrace}",
                        System.Diagnostics.EventLogEntryType.Error);

                    // Display error message to user
                    ScriptManager.RegisterStartupScript(this, GetType(), "loadError",
                        "alert('Failed to load order details. Please try again.');", true);
                }
            }
        }

        private void SendConfirmationEmail(int orderId, string email)
        {
            try
            {
                // In a real application, implement proper email sending logic
                // This is just a placeholder implementation
                string subject = $"Order Confirmation #{orderId}";
                string body = $@"
                    <h2>Thank you for your order!</h2>
                    <p>Your order #{orderId} has been received and is being processed.</p>
                    <p>You can view your order details anytime in your account.</p>
                    <p>Thank you for shopping with us!</p>";

                // Uncomment and implement actual email sending code
                // EmailService.SendEmail(email, subject, body);
            }
            catch (Exception ex)
            {
                // Log email error but don't show to user
                System.Diagnostics.EventLog.WriteEntry(
                    "Application",
                    $"Error sending confirmation email: {ex.Message}\nStack Trace: {ex.StackTrace}",
                    System.Diagnostics.EventLogEntryType.Warning);
            }
        }

        protected void Page_PreRender(object sender, EventArgs e)
        {
            // Clear the order ID from session so user can't refresh and resubmit
            if (Session["OrderID"] != null)
            {
                Session.Remove("OrderID");
            }
        }
    }
}