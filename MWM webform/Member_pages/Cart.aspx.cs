using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace MWM_webform.Member_pages
{
    public partial class Cart : System.Web.UI.Page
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

                LoadCartItems();
            }
        }

        private void LoadCartItems()
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            DataTable dtCart = new DataTable();

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                string query = @"
                    SELECT c.CartItemID, p.ProductID, p.ProductName, p.ImagePath, 
                           p.Price, c.Quantity, (p.Price * c.Quantity) AS TotalPrice
                    FROM Cart c
                    INNER JOIN Products p ON c.ProductID = p.ProductID
                    WHERE c.UserID = @UserID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", userId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dtCart);
            }

            if (dtCart != null && dtCart.Rows.Count > 0)
            {
                pnlCartItems.Visible = true;
                pnlEmptyCart.Visible = false;
                rptCartItems.DataSource = dtCart;
                rptCartItems.DataBind();
                CalculateTotals(dtCart);
            }
            else
            {
                pnlCartItems.Visible = false;
                pnlEmptyCart.Visible = true;
            }
        }

        private void CalculateTotals(DataTable cartItems)
        {
            decimal subtotal = 0;
            foreach (DataRow row in cartItems.Rows)
            {
                subtotal += Convert.ToDecimal(row["TotalPrice"]);
            }

            decimal shipping = subtotal >= 50 ? 0 : 5.99m;
            decimal tax = subtotal * 0.08m;
            decimal total = subtotal + shipping + tax;

            litSubtotal.Text = subtotal.ToString("C");
            litShipping.Text = shipping.ToString("C");
            litTax.Text = tax.ToString("C");
            litTotal.Text = total.ToString("C");
        }

        protected void rptCartItems_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "RemoveItem")
            {
                int cartItemId = Convert.ToInt32(e.CommandArgument);
                RemoveCartItem(cartItemId);
            }
            else if (e.CommandName == "UpdateItem")
            {
                int cartItemId = Convert.ToInt32(e.CommandArgument);
                TextBox txtQuantity = (TextBox)e.Item.FindControl("txtQuantity");

                if (int.TryParse(txtQuantity.Text.Trim(), out int newQuantity))
                {
                    UpdateCartItem(cartItemId, newQuantity);
                }
            }
        }

        private void RemoveCartItem(int cartItemId)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                string query = "DELETE FROM Cart WHERE CartItemID = @CartItemID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@CartItemID", cartItemId);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            LoadCartItems();
        }

        private void UpdateCartItem(int cartItemId, int newQuantity)
        {
            if (newQuantity < 1) newQuantity = 1;

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                string query = "UPDATE Cart SET Quantity = @Quantity WHERE CartItemID = @CartItemID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Quantity", newQuantity);
                cmd.Parameters.AddWithValue("@CartItemID", cartItemId);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            LoadCartItems();
        }

        protected void btnContinueShopping_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Public_pages/ProductList.aspx");
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Member_pages/CheckOut.aspx");
        }

        protected void btnBrowseProducts_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Public_pages/ProductList.aspx");
        }

    }
}