using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MWM_webform.Public_pages
{
    public partial class OrderDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    int orderId = Convert.ToInt32(Request.QueryString["id"]);
                    LoadOrderDetails(orderId);
                }
                else
                {
                    Response.Redirect("~/Public_pages/OrderHistory.aspx");
                }
            }
        }

        private void LoadOrderDetails(int orderId)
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

                    // Set status step classes
                    SetStatusClasses(litStatus.Text);
                }
                orderReader.Close();

                string itemsQuery = @"SELECT od.OrderDetailID, od.ProductID, p.ProductName, p.ImagePath, od.Price, od.Quantity, (od.Price * od.Quantity) AS TotalPrice FROM OrderDetails od INNER JOIN Products p ON od.ProductID = p.ProductID WHERE od.OrderID = @OrderID";

                SqlCommand itemsCmd = new SqlCommand(itemsQuery, con);
                itemsCmd.Parameters.AddWithValue("@OrderID", orderId);

                SqlDataReader itemsReader = itemsCmd.ExecuteReader();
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

        protected void btnReview_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            int productId = Convert.ToInt32(btn.CommandArgument);
            int orderId = Convert.ToInt32(Request.QueryString["id"]);

            Response.Redirect($"~/Member/WriteReview.aspx?productId={productId}&orderId={orderId}");
        }

       
    }
}
