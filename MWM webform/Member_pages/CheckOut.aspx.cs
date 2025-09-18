using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MWM_webform.Member_pages
{
    public partial class CheckOut : System.Web.UI.Page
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

                LoadUserDetails();
                LoadCartItems();
                
            }
        }

        private void LoadUserDetails()
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                string query = "SELECT Username, Email, FullName, PhoneNumber, Address, City, State, ZipCode FROM Users WHERE UserID = @UserID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", userId);

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    txtFullName.Text = reader["FullName"].ToString();
                    txtEmail.Text = reader["Email"].ToString();
                    txtPhone.Text = reader["PhoneNumber"].ToString();
                    txtAddress.Text = reader["Address"].ToString();
                    txtCity.Text = reader["City"].ToString();
                    txtState.Text = reader["State"].ToString();
                    txtZipCode.Text = reader["ZipCode"].ToString();
                }
            }
        }

        private void LoadCartItems()
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            DataTable dtCart = new DataTable();

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                string query = @"
                    SELECT p.ProductID, p.ProductName, p.ImagePath, 
                           p.Price, c.Quantity, (p.Price * c.Quantity) AS TotalPrice
                    FROM Cart c
                    INNER JOIN Products p ON c.ProductID = p.ProductID
                    WHERE c.UserID = @UserID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", userId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dtCart);
            }

            if (dtCart.Rows.Count > 0)
            {
                rptOrderItems.DataSource = dtCart;
                rptOrderItems.DataBind();
                CalculateTotals(dtCart);
            }
            else
            {
                // Redirect if cart is empty
                Response.Redirect("~/Member_pages/Cart.aspx");
            }
        }

        private void CalculateTotals(DataTable cartItems)
        {
            decimal subtotal = 0;
            foreach (DataRow row in cartItems.Rows)
            {
                subtotal += Convert.ToDecimal(row["TotalPrice"]);
            }

            // Calculate shipping (free for orders over $50, otherwise $5.99)
            decimal shipping = subtotal >= 50 ? 0 : 5.99m;

            // Calculate tax (8% of subtotal)
            decimal tax = subtotal * 0.08m;

            // Calculate total
            decimal total = subtotal + shipping + tax;

            litSubtotal.Text = subtotal.ToString("C");
            litShipping.Text = shipping.ToString("C");
            litTax.Text = tax.ToString("C");
            litTotal.Text = total.ToString("C");
        }


        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                
                    int userId = Convert.ToInt32(Session["UserID"]);
                    int orderId = CreateOrder(userId);
                    TransferCartToOrderDetails(userId, orderId);
                    ClearCart(userId);

                    // Set confirmation modal data
                    litConfirmationOrderId.Text = "ORDER #" + orderId.ToString("D8");
                    litConfirmationDate.Text = DateTime.Now.ToString("MMMM dd, yyyy h:mm tt");
                    litConfirmationPayment.Text = rbPayPal.Checked ? "PayPal" : "Cash on Delivery";

                    // Format shipping address
                    string shippingAddress = $@"{txtFullName.Text}<br>
                                    {txtAddress.Text}<br>
                                    {txtCity.Text}, {txtState.Text} {txtZipCode.Text}<br>
                                    {ddlCountry.SelectedItem.Text}";
                    litConfirmationShipping.Text = shippingAddress;

                    // Set amounts
                    litConfirmationSubtotal.Text = litSubtotal.Text;
                    litConfirmationShippingFee.Text = litShipping.Text;
                    litConfirmationTax.Text = litTax.Text;
                    litConfirmationTotal.Text = litTotal.Text;

                    // Show modal
                    orderConfirmationModal.Style["display"] = "block";
                
                
            }
        }

        private int CreateOrder(int userId)
        {
            string paymentMethod = rbPayPal.Checked ? "PayPal" : "Cash on Delivery";

            string shippingAddress = $"{txtFullName.Text}\n{txtAddress.Text}\n{txtCity.Text}, {txtState.Text} {txtZipCode.Text}\n{txtPhone.Text}";

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                string query = @"
                    INSERT INTO Orders (UserID, OrderDate, TotalAmount, ShippingAddress)
                    VALUES (@UserID, @OrderDate, @TotalAmount, @ShippingAddress);
                    SELECT SCOPE_IDENTITY();";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", userId);
                cmd.Parameters.AddWithValue("@OrderDate", DateTime.Now);
                cmd.Parameters.AddWithValue("@TotalAmount", decimal.Parse(litTotal.Text.Replace("$", "")));
                cmd.Parameters.AddWithValue("@PaymentMethod", paymentMethod);
                cmd.Parameters.AddWithValue("@ShippingAddress", shippingAddress);
                

                con.Open();
                return Convert.ToInt32(cmd.ExecuteScalar());
            }
        }

        private void TransferCartToOrderDetails(int userId, int orderId)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                string query = @"
                    INSERT INTO OrderDetails (OrderID, ProductID, Price, Quantity)
                    SELECT @OrderID, p.ProductID, p.Price, c.Quantity
                    FROM Cart c
                    INNER JOIN Products p ON c.ProductID = p.ProductID
                    WHERE c.UserID = @UserID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@OrderID", orderId);
                cmd.Parameters.AddWithValue("@UserID", userId);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void ClearCart(int userId)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                string query = "DELETE FROM Cart WHERE UserID = @UserID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", userId);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}