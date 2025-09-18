using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MWM_webform.Admin_pages
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserRole"] == null || !Session["UserRole"].ToString().Equals("Admin", StringComparison.OrdinalIgnoreCase))
                {
                    Response.Redirect("~/Account/LoginForm.aspx?returnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
                }

                LoadDashboardData();
            }
        }

        private void LoadDashboardData()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                // Get total sales
                using (SqlCommand salesCmd = new SqlCommand("SELECT SUM(TotalAmount) FROM Orders WHERE Status = 'Delivered'", con))
                {
                    object totalSalesObj = salesCmd.ExecuteScalar();
                    decimal totalSales = totalSalesObj != DBNull.Value ? Convert.ToDecimal(totalSalesObj) : 0;
                    litTotalSales.Text = totalSales.ToString("C");
                }

                // Get product count
                using (SqlCommand productCmd = new SqlCommand("SELECT COUNT(*) FROM Products WHERE IsActive = 1", con))
                {
                    litProductCount.Text = productCmd.ExecuteScalar().ToString();
                }

                // Get customer count
                using (SqlCommand customerCmd = new SqlCommand("SELECT COUNT(*) FROM Users", con))
                {
                    litCustomerCount.Text = customerCmd.ExecuteScalar().ToString();
                }

                // Get pending orders count
                using (SqlCommand pendingCmd = new SqlCommand("SELECT COUNT(*) FROM Orders WHERE Status = 'Pending'", con))
                {
                    litPendingOrders.Text = pendingCmd.ExecuteScalar().ToString();
                }

                // Get recent orders
                using (SqlDataAdapter da = new SqlDataAdapter(@"SELECT TOP 5 o.OrderID, o.OrderDate, u.FullName AS CustomerName, 
                                                                 o.TotalAmount, o.Status 
                                                                 FROM Orders o INNER JOIN Users u ON o.UserID = u.UserID
                                                                 ORDER BY o.OrderDate DESC", con))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvRecentOrders.DataSource = dt;
                    gvRecentOrders.DataBind();
                }
            }
        }
    }
}
