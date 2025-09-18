using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net.NetworkInformation;

namespace MWM_webform.Admin_pages
{
    public partial class ManageOrders : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {   
                BindOrders();
            }
        }

        private void BindOrders(string status = "All")
        {
            string query = @"SELECT o.OrderID, o.OrderDate, u.FullName AS CustomerName, 
                           o.TotalAmount, o.Status 
                           FROM Orders o INNER JOIN Users u ON o.UserID = u.UserID";

            if (status != "All")
            {
                query += " WHERE o.Status = @Status";
            }

            query += " ORDER BY o.OrderDate DESC";

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                SqlCommand cmd = new SqlCommand(query, con);

                if (status != "All")
                {
                    cmd.Parameters.AddWithValue("@Status", status);
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvOrders.DataSource = dt;
                gvOrders.DataBind();
            }
        }

        protected void ddlOrderStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindOrders(ddlOrderStatus.SelectedValue);
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewDetails")
            {
                int orderId = Convert.ToInt32(e.CommandArgument);
                ShowOrderDetails(orderId);
                orderDetailsModal.Style["display"] = "block";
            }
        }

        private void ShowOrderDetails(int orderId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string orderQuery = @"SELECT o.OrderID, o.OrderDate, o.TotalAmount, o.Status, 
                            o.PaymentMethod, o.TrackingNumber, o.ShippingAddress,
                            u.FullName, u.Email, u.PhoneNumber
                            FROM Orders o
                            INNER JOIN Users u ON o.UserID = u.UserID
                            WHERE o.OrderID = @OrderID";

                SqlCommand orderCmd = new SqlCommand(orderQuery, con);
                orderCmd.Parameters.AddWithValue("@OrderID", orderId);

                con.Open();
                SqlDataReader orderReader = orderCmd.ExecuteReader();

                if (orderReader.Read())
                {
                    // Debug: Check if data is being read
                    System.Diagnostics.Debug.WriteLine("Order found: " + orderReader["OrderID"]);

                    litOrderID.Text = orderId.ToString();
                    litOrderDate.Text = Convert.ToDateTime(orderReader["OrderDate"]).ToString("MMMM dd, yyyy");
                    litStatus.Text = orderReader["Status"].ToString();
                    litPaymentMethod.Text = orderReader["PaymentMethod"].ToString();
                    litTrackingNumber.Text = orderReader["TrackingNumber"].ToString();

                    string shippingAddress = $@"{orderReader["FullName"]}<br>
                                    {orderReader["ShippingAddress"]}<br>
                                    Email: {orderReader["Email"]}<br>
                                    Phone: {orderReader["PhoneNumber"]}";
                    litShippingAddress.Text = shippingAddress;

                    decimal subtotal = Convert.ToDecimal(orderReader["TotalAmount"]);
                    decimal shipping = 5.99m;
                    decimal tax = subtotal * 0.08m;

                    litSubtotal.Text = subtotal.ToString("C");
                    litShippingCost.Text = shipping.ToString("C");
                    litTax.Text = tax.ToString("C");
                    litGrandTotal.Text = (subtotal + shipping + tax).ToString("C");

                    SetStatusClasses(litStatus.Text);
                }
                else
                {
                    System.Diagnostics.Debug.WriteLine("No order found for ID: " + orderId);
                }
                orderReader.Close();

                // Load order items
                string itemsQuery = @"SELECT od.OrderDetailID, od.ProductID, p.ProductName, 
                            p.ImagePath, od.Price, od.Quantity, 
                            (od.Price * od.Quantity) AS TotalPrice 
                            FROM OrderDetails od 
                            INNER JOIN Products p ON od.ProductID = p.ProductID 
                            WHERE od.OrderID = @OrderID";

                SqlCommand itemsCmd = new SqlCommand(itemsQuery, con);
                itemsCmd.Parameters.AddWithValue("@OrderID", orderId);

                SqlDataReader itemsReader = itemsCmd.ExecuteReader();

                // Debug: Check if items exist
                if (!itemsReader.HasRows)
                {
                    System.Diagnostics.Debug.WriteLine("No items found for order: " + orderId);
                }

                rptOrderItems.DataSource = itemsReader;
                rptOrderItems.DataBind();
                itemsReader.Close();
            }
        }

        private void SetStatusClasses(string currentStatus)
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

        protected void LoadOrderDetails(object sender, EventArgs e)
        {
            string orderId = Request.Form["__EVENTARGUMENT"];
            ShowOrderDetails(Convert.ToInt32(orderId));
            orderDetailsModal.Style["display"] = "block";
        }

        protected void gvOrders_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                DropDownList ddlStatus = (DropDownList)e.Row.FindControl("ddlUpdateStatus");
                string currentStatus = DataBinder.Eval(e.Row.DataItem, "Status").ToString();

                // Disable status dropdown for completed/cancelled orders
                if (currentStatus == "Delivered" || currentStatus == "Cancelled")
                {
                    ddlStatus.Enabled = false;
                    ddlStatus.ToolTip = "Cannot change status for completed/cancelled orders";
                }
            }
        }


        protected void ddlUpdateStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            DropDownList ddlStatus = (DropDownList)sender;
            GridViewRow row = (GridViewRow)ddlStatus.NamingContainer;

            if (ddlStatus.SelectedValue != "")
            {
                int orderId = Convert.ToInt32(gvOrders.DataKeys[row.RowIndex].Value);
                string newStatus = ddlStatus.SelectedValue;

                string updateQuery = "UPDATE Orders SET Status=@Status WHERE OrderID=@OrderID";

                using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand(updateQuery, con);
                    cmd.Parameters.AddWithValue("@Status", newStatus);
                    cmd.Parameters.AddWithValue("@OrderID", orderId);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                // Rebind to refresh the grid
                BindOrders(ddlOrderStatus.SelectedValue);

                // Reset the dropdown
                ddlStatus.SelectedIndex = 0;
            }
        }

    }
}