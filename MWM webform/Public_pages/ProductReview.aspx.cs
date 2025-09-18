using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace MWM_webform.Public_pages
{
    public partial class ProductReview : System.Web.UI.Page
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

                if (Request.QueryString["productId"] == null || Request.QueryString["orderId"] == null)
                {
                    Response.Redirect("~/Public_pages/OrderHistory.aspx");
                    return;
                }

                int productId = Convert.ToInt32(Request.QueryString["productId"]);
                int orderId = Convert.ToInt32(Request.QueryString["orderId"]);

                LoadProductDetails(productId, orderId);
                CheckExistingReview(productId, orderId);
            }
        }

        protected void cvRating_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !string.IsNullOrEmpty(hfRating.Value) && hfRating.Value != "0";
        }

        private void LoadProductDetails(int productId, int orderId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"SELECT p.ProductName, p.ImagePath, o.OrderID 
                                FROM Products p
                                INNER JOIN OrderDetails od ON p.ProductID = od.ProductID
                                INNER JOIN Orders o ON od.OrderID = o.OrderID
                                WHERE p.ProductID = @ProductID AND o.OrderID = @OrderID AND o.UserID = @UserID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ProductID", productId);
                cmd.Parameters.AddWithValue("@OrderID", orderId);
                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    litProductName.Text = reader["ProductName"].ToString();
                    litOrderID.Text = reader["OrderID"].ToString();

                    string imagePath = reader["ImagePath"].ToString();
                    if (!string.IsNullOrEmpty(imagePath))
                    {
                        imgProduct.ImageUrl = imagePath;
                        imgProduct.AlternateText = reader["ProductName"].ToString();
                    }
                }
                else
                {
                    // Product not found in user's orders
                    Response.Redirect("~/Public_pages/OrderHistory.aspx");
                }
            }
        }

        private void CheckExistingReview(int productId, int orderId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"SELECT Rating, ReviewTitle, ReviewText 
                                FROM ProductReviews 
                                WHERE ProductID = @ProductID AND OrderID = @OrderID AND UserID = @UserID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ProductID", productId);
                cmd.Parameters.AddWithValue("@OrderID", orderId);
                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    // Existing review found - populate form
                    hfRating.Value = reader["Rating"].ToString();
                    txtReviewTitle.Text = reader["ReviewTitle"].ToString();
                    txtReviewText.Text = reader["ReviewText"].ToString();

                    // Update star display
                    Page.ClientScript.RegisterStartupScript(this.GetType(), "SetRatingStars",
                        $"$('.rating-stars .star').each(function() {{ " +
                        $"if ($(this).data('value') <= {hfRating.Value}) {{ " +
                        "$(this).html('<i class=\"fas fa-star\"></i>'); }" +
                        "else { $(this).html('<i class=\"far fa-star\"></i>'); }" +
                        "});", true);

                    btnSubmit.Text = "Update Review";
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int productId = Convert.ToInt32(Request.QueryString["productId"]);
                int orderId = Convert.ToInt32(Request.QueryString["orderId"]);
                int userId = Convert.ToInt32(Session["UserID"]);
                int rating = Convert.ToInt32(hfRating.Value);
                string title = txtReviewTitle.Text.Trim();
                string reviewText = txtReviewText.Text.Trim();

                string connectionString = ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();

                    // Check if review already exists
                    string checkQuery = @"SELECT COUNT(*) FROM ProductReviews 
                                         WHERE ProductID = @ProductID AND OrderID = @OrderID AND UserID = @UserID";
                    SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                    checkCmd.Parameters.AddWithValue("@ProductID", productId);
                    checkCmd.Parameters.AddWithValue("@OrderID", orderId);
                    checkCmd.Parameters.AddWithValue("@UserID", userId);

                    int exists = Convert.ToInt32(checkCmd.ExecuteScalar());

                    if (exists > 0)
                    {
                        // Update existing review
                        string updateQuery = @"UPDATE ProductReviews 
                                             SET Rating = @Rating, ReviewTitle = @ReviewTitle, 
                                                 ReviewText = @ReviewText, ReviewDate = GETDATE()
                                             WHERE ProductID = @ProductID AND OrderID = @OrderID AND UserID = @UserID";

                        SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                        updateCmd.Parameters.AddWithValue("@Rating", rating);
                        updateCmd.Parameters.AddWithValue("@ReviewTitle", title);
                        updateCmd.Parameters.AddWithValue("@ReviewText", reviewText);
                        updateCmd.Parameters.AddWithValue("@ProductID", productId);
                        updateCmd.Parameters.AddWithValue("@OrderID", orderId);
                        updateCmd.Parameters.AddWithValue("@UserID", userId);

                        updateCmd.ExecuteNonQuery();
                    }
                    else
                    {
                        // Insert new review
                        string insertQuery = @"INSERT INTO ProductReviews 
                                             (ProductID, OrderID, UserID, Rating, ReviewTitle, ReviewText, ReviewDate)
                                             VALUES (@ProductID, @OrderID, @UserID, @Rating, @ReviewTitle, @ReviewText, GETDATE())";

                        SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                        insertCmd.Parameters.AddWithValue("@ProductID", productId);
                        insertCmd.Parameters.AddWithValue("@OrderID", orderId);
                        insertCmd.Parameters.AddWithValue("@UserID", userId);
                        insertCmd.Parameters.AddWithValue("@Rating", rating);
                        insertCmd.Parameters.AddWithValue("@ReviewTitle", title);
                        insertCmd.Parameters.AddWithValue("@ReviewText", reviewText);

                        insertCmd.ExecuteNonQuery();
                    }

                    // Update product average rating
                    UpdateProductRating(con, productId);
                }

                Response.Redirect("~/Member/OrderHistory.aspx?reviewSubmitted=true");
            }
        }

        private void UpdateProductRating(SqlConnection con, int productId)
        {
            string updateRatingQuery = @"UPDATE Products 
                                       SET AverageRating = (
                                           SELECT AVG(CAST(Rating AS DECIMAL(3,1))) 
                                           FROM ProductReviews 
                                           WHERE ProductID = @ProductID
                                       ),
                                       ReviewCount = (
                                           SELECT COUNT(*) 
                                           FROM ProductReviews 
                                           WHERE ProductID = @ProductID
                                       )
                                       WHERE ProductID = @ProductID";

            SqlCommand updateRatingCmd = new SqlCommand(updateRatingQuery, con);
            updateRatingCmd.Parameters.AddWithValue("@ProductID", productId);
            updateRatingCmd.ExecuteNonQuery();
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Member_pages/UserProfile.aspx");
        }
    }
}