using MWM_webform.Public_pages;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net.NetworkInformation;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MWM_webform.Member_pages
{
    public partial class UserProfile : System.Web.UI.Page
    {
        // Pagination and filtering properties
        private int CurrentPage
        {
            get => ViewState["CurrentPage"] != null ? (int)ViewState["CurrentPage"] : 1;
            set => ViewState["CurrentPage"] = value;
        }

        private string CurrentStatusFilter
        {
            get => ViewState["StatusFilter"]?.ToString() ?? "All";
            set => ViewState["StatusFilter"] = value;
        }

        private DateTime? FromDate
        {
            get => ViewState["FromDate"] as DateTime?;
            set => ViewState["FromDate"] = value;
        }

        private DateTime? ToDate
        {
            get => ViewState["ToDate"] as DateTime?;
            set => ViewState["ToDate"] = value;
        }

        private const int PageSize = 10;

        private string ActiveSection
        {
            get => ViewState["ActiveSection"]?.ToString() ?? "profile-section"; // Default to profile section
            set => ViewState["ActiveSection"] = value;
        } 
        protected void Page_Load(object sender, EventArgs e)
        {
                if (!IsPostBack)
                {
                    if (Session["UserID"] == null)
                    {
                        Response.Redirect("~/Account/LoginForm.aspx");
                        return;
                    }

                    LoadUserProfile();
                    InitializeOrderHistory();
                    BindOrders();
                    BindWishlist();

                    // Check if coming from order details view
                    if (Request.QueryString["orderId"] != null && int.TryParse(Request.QueryString["orderId"], out int orderId))
                    {
                        LoadOrderDetails(orderId);
                        ActiveSection = "order-details-section";
                    }
                    else if (Request.QueryString["tab"] == "password")
                    {
                        ActiveSection = "password-change-section";
                    }
                    else if (Request.QueryString["tab"] == "wishlist")
                    {
                        ActiveSection = "wishlist-section";
                    }
                    else if (Request.QueryString["tab"] == "orders")
                    {
                        ActiveSection = "order-history-section";
                    }
                }

                // Show the active section on every load (including postbacks)
                Page.ClientScript.RegisterStartupScript(this.GetType(), "ShowActiveSection",
                    $"showSection('{ActiveSection}');", true);
            }

        private void LoadUserProfile()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"SELECT Username, Email, FullName, PhoneNumber, CreatedAt 
                              FROM Users 
                              WHERE UserID = @UserID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", userId);

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    lblUserName.Text = reader["Username"].ToString();
                    lblFullname.Text = reader["FullName"].ToString();
                    lblUserEmail.Text = reader["Email"].ToString();
                    lblJoinDate.Text = Convert.ToDateTime(reader["CreatedAt"]).ToString("MMMM dd, yyyy");
                    lblPhoneNumber.Text = reader["PhoneNumber"].ToString();
                }
            }
        }

        private void InitializeOrderHistory()
        {
            // Set default date range (last 3 months)
            txtFromDate.Text = DateTime.Now.AddMonths(-3).ToString("yyyy-MM-dd");
            txtToDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            FromDate = DateTime.Now.AddMonths(-3);
            ToDate = DateTime.Now;
        }

        protected void BindOrders()
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            DataTable dtOrders = new DataTable();

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                string query = @"SELECT OrderID, OrderDate, TotalAmount, Status 
                              FROM Orders 
                              WHERE UserID = @UserID";

                // Apply filters
                if (CurrentStatusFilter != "All")
                    query += " AND Status = @Status";
                if (FromDate.HasValue)
                    query += " AND OrderDate >= @FromDate";
                if (ToDate.HasValue)
                    query += " AND OrderDate <= @ToDate";

                query += " ORDER BY OrderDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", userId);

                if (CurrentStatusFilter != "All")
                    cmd.Parameters.AddWithValue("@Status", CurrentStatusFilter);
                if (FromDate.HasValue)
                    cmd.Parameters.AddWithValue("@FromDate", FromDate.Value);
                if (ToDate.HasValue)
                    cmd.Parameters.AddWithValue("@ToDate", ToDate.Value.AddDays(1));

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dtOrders);
            }

            // Pagination logic
            int totalRecords = dtOrders.Rows.Count;
            int totalPages = (int)Math.Ceiling((double)totalRecords / PageSize);

            litTotalPages.Text = totalPages.ToString();
            litCurrentPage.Text = CurrentPage.ToString();

            btnPrevPage.Enabled = CurrentPage > 1;
            btnNextPage.Enabled = CurrentPage < totalPages;

            // Get current page data
            DataTable pagedDt = dtOrders.Clone();
            int startIndex = (CurrentPage - 1) * PageSize;
            int endIndex = Math.Min(startIndex + PageSize, totalRecords);

            for (int i = startIndex; i < endIndex; i++)
            {
                pagedDt.ImportRow(dtOrders.Rows[i]);
            }

            gvOrders.DataSource = pagedDt;
            gvOrders.DataBind();
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewOrder")
            {
                int orderId = Convert.ToInt32(e.CommandArgument);
                LoadOrderDetails(orderId);

                // Switch to order details view
                Page.ClientScript.RegisterStartupScript(this.GetType(), "ShowOrderDetails",
                    "showSection('order-details-section');", true);
            }
        }

        private void LoadOrderDetails(int orderId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                // Get order header information
                string orderQuery = @"SELECT o.OrderID, o.OrderDate, o.TotalAmount, o.Status, 
                                   o.PaymentMethod, o.TrackingNumber, o.ShippingAddress,
                                   u.FullName, u.Email, u.PhoneNumber
                                   FROM Orders o
                                   INNER JOIN Users u ON o.UserID = u.UserID
                                   WHERE o.OrderID = @OrderID AND o.UserID = @UserID";

                SqlCommand orderCmd = new SqlCommand(orderQuery, con);
                orderCmd.Parameters.AddWithValue("@OrderID", orderId);
                orderCmd.Parameters.AddWithValue("@UserID", userId);

                con.Open();
                SqlDataReader orderReader = orderCmd.ExecuteReader();

                if (orderReader.Read())
                {
                    // Populate order header information
                    litOrderID.Text = orderId.ToString();
                    litOrderDate.Text = Convert.ToDateTime(orderReader["OrderDate"]).ToString("MMMM dd, yyyy");
                    litStatus.Text = orderReader["Status"].ToString();
                    litPaymentMethod.Text = orderReader["PaymentMethod"].ToString();
                    litTrackingNumber.Text = orderReader["TrackingNumber"].ToString();

                    // Format shipping address
                    string shippingAddress = $@"{orderReader["FullName"]}<br>
                                           {orderReader["ShippingAddress"]}<br>
                                           Email: {orderReader["Email"]}<br>
                                           Phone: {orderReader["PhoneNumber"]}";
                    litShippingAddress.Text = shippingAddress;

                    // Calculate order totals
                    decimal subtotal = Convert.ToDecimal(orderReader["TotalAmount"]);
                    decimal shipping = 5.99m; // Fixed shipping cost for example
                    decimal tax = subtotal * 0.08m; // 8% tax for example

                    litSubtotal.Text = subtotal.ToString("C");
                    litShippingCost.Text = shipping.ToString("C");
                    litTax.Text = tax.ToString("C");
                    litGrandTotal.Text = (subtotal + shipping + tax).ToString("C");

                    // Update order status timeline
                    UpdateStatusTimeline(orderReader["Status"].ToString());
                }
                orderReader.Close();

                // Get order items
                string itemsQuery = @"SELECT od.OrderDetailID, od.ProductID, p.ProductName, p.ImagePath, 
                                 od.Price, od.Quantity, (od.Price * od.Quantity) AS TotalPrice 
                                 FROM OrderDetails od 
                                 INNER JOIN Products p ON od.ProductID = p.ProductID 
                                 WHERE od.OrderID = @OrderID";

                SqlCommand itemsCmd = new SqlCommand(itemsQuery, con);
                itemsCmd.Parameters.AddWithValue("@OrderID", orderId);

                SqlDataReader itemsReader = itemsCmd.ExecuteReader();
                rptOrderItems.DataSource = itemsReader;
                rptOrderItems.DataBind();
                itemsReader.Close();
            }
        }

        private void UpdateStatusTimeline(string currentStatus)
        {
            stepPending.Attributes["class"] = "status-step " + GetStatusClass("Pending", currentStatus);
            stepShipped.Attributes["class"] = "status-step " + GetStatusClass("Shipped", currentStatus);
            stepDelivered.Attributes["class"] = "status-step " + GetStatusClass("Delivered", currentStatus);
        }

        private string GetStatusClass(string status, string currentStatus)
        {
            if (status == currentStatus)
                return "active";

            switch (currentStatus)
            {
                case "Shipped":
                    return status == "Pending" ? "completed" : "";
                case "Delivered":
                    return "completed";
                default:
                    return "";
            }
        }

        protected void btnBackToHistory_Click(object sender, EventArgs e)
        {
            // Return to order history view
            Page.ClientScript.RegisterStartupScript(this.GetType(), "ShowOrderHistory",
                "showSection('order-history-section');", true);
        }

        protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            CurrentStatusFilter = ddlStatusFilter.SelectedValue;
            CurrentPage = 1;
            ActiveSection = "order-history-section";
            BindOrders();
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            if (DateTime.TryParse(txtFromDate.Text, out DateTime from))
                FromDate = from;
            else
                FromDate = null;

            if (DateTime.TryParse(txtToDate.Text, out DateTime to))
                ToDate = to;
            else
                ToDate = null;

            CurrentPage = 1;
            ActiveSection = "order-history-section";
            BindOrders();
        }

        protected void btnPrevPage_Click(object sender, EventArgs e)
        {
            if (CurrentPage > 1)
            {
                CurrentPage--;
                ActiveSection = "order-history-section";
                BindOrders();
            }
        }

        protected void btnNextPage_Click(object sender, EventArgs e)
        {
            CurrentPage++;
            ActiveSection = "order-history-section";
            BindOrders();
        }

        protected void rptOrderItems_ItemCommand(object source, CommandEventArgs e)
        {
            if (e.CommandName == "ReviewProduct")
            {
                int productId = Convert.ToInt32(e.CommandArgument);
                int orderId = Convert.ToInt32(litOrderID.Text);
                Response.Redirect($"~/Public_pages/ProductReview.aspx?productId={productId}&orderId={orderId}");
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Page.ClientScript.RegisterStartupScript(this.GetType(), "ShowOrderHistory",
                "showSection('order-history-section');", true);
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    int userId = Convert.ToInt32(Session["UserID"]);
                    string currentPassword = txtCurrentPassword.Text;
                    string newPassword = txtNewPassword.Text;

                    // Verify current password and change password
                    if (VerifyAndChangePassword(userId, currentPassword, newPassword))
                    {
                        lblPasswordChangeMessage.Text = "Password changed successfully!";
                        lblPasswordChangeMessage.Visible = true;
                        lblPasswordChangeError.Visible = false;

                        // Clear fields
                        txtCurrentPassword.Text = "";
                        txtNewPassword.Text = "";
                        txtConfirmPassword.Text = "";
                    }
                    else
                    {
                        lblPasswordChangeError.Text = "Password change failed. Current password may be incorrect.";
                        lblPasswordChangeError.Visible = true;
                    }
                }
                catch (Exception ex)
                {
                    lblPasswordChangeError.Text = "An error occurred: " + ex.Message;
                    lblPasswordChangeError.Visible = true;
                }
            }
        }
        private bool VerifyAndChangePassword(int userId, string currentPassword, string newPassword)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                // First verify the current password
                string verifyQuery = "SELECT Password FROM Users WHERE UserID = @UserID";
                SqlCommand verifyCmd = new SqlCommand(verifyQuery, con);
                verifyCmd.Parameters.AddWithValue("@UserID", userId);

                con.Open();
                string storedPassword = verifyCmd.ExecuteScalar()?.ToString();

                if (storedPassword == null || storedPassword != currentPassword)
                {
                    return false;
                }

                // If current password is correct, update to new password
                string updateQuery = "UPDATE Users SET Password = @Password WHERE UserID = @UserID";
                SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                updateCmd.Parameters.AddWithValue("@Password", newPassword);
                updateCmd.Parameters.AddWithValue("@UserID", userId);

                int rowsAffected = updateCmd.ExecuteNonQuery();
                return rowsAffected == 1;
            }
     
        }

        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;
        }

        private void BindWishlist()
        {
            List<Product> wishlist = new List<Product>();
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                string query = @"SELECT p.ProductID, p.ProductName, p.Description, p.Price, p.ImagePath 
                                FROM Wishlist w 
                                INNER JOIN Products p ON w.ProductID = p.ProductID 
                                WHERE w.UserID = @UserID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", userId);
                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    string imagePath = reader["ImagePath"].ToString();
                    // Fix image path if it's stored as relative path
                    if (!imagePath.StartsWith("http") && !imagePath.StartsWith("/"))
                    {
                        imagePath = "~/" + imagePath.TrimStart('~', '/');
                    }

                    wishlist.Add(new Product
                    {
                        ProductID = Convert.ToInt32(reader["ProductID"]),
                        ProductName = reader["ProductName"].ToString(),
                        Description = reader["Description"].ToString(),
                        Price = Convert.ToDecimal(reader["Price"]),
                        ImagePath = imagePath
                    });
                }
            }

            if (wishlist.Count == 0)
            {
                pnlEmpty.Visible = true;
                rptWishlist.Visible = false;
            }
            else
            {
                pnlEmpty.Visible = false;
                rptWishlist.Visible = true;
                rptWishlist.DataSource = wishlist;
                rptWishlist.DataBind();
            }
        }

        protected void rptWishlist_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Remove")
            {
                int productId = Convert.ToInt32(e.CommandArgument);
                int userId = Convert.ToInt32(Session["UserID"]);

                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    string query = "DELETE FROM Wishlist WHERE UserID = @UserID AND ProductID = @ProductID";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@ProductID", productId);
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        lblMessage.Text = "Item successfully removed from wishlist.";
                        lblMessage.ForeColor = System.Drawing.Color.Green;
                    }
                    else
                    {
                        lblMessage.Text = "Error removing item from wishlist.";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                    }
                }
                ActiveSection = "wishlist-section";
                BindWishlist();
            }
        }
    }
}