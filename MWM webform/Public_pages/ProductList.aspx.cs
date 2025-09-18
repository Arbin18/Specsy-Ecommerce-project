using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MWM_webform.Public_pages
{
    public partial class ProductList : System.Web.UI.Page
    {
        private int currentPage = 1;
        private const int PageSize = 12;
        private string currentCategory = "";
        private string currentSearch = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCategories();
                BindProducts();
            }
        }

        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;
        }

        private void BindCategories()
        {
            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                string query = "SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryName";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();

                ddlCategories.DataSource = cmd.ExecuteReader();
                ddlCategories.DataTextField = "CategoryName";
                ddlCategories.DataValueField = "CategoryID";
                ddlCategories.DataBind();

                ddlCategories.Items.Insert(0, new ListItem("All Categories", "0"));
            }
        }

        private void BindProducts()
        {
            List<Product> products = new List<Product>();

            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                string query = @"SELECT p.ProductID, p.ProductName, p.Description, p.Price, 
                                p.ImagePath, c.CategoryName, p.StockQuantity
                                FROM Products p
                                INNER JOIN Categories c ON p.CategoryID = c.CategoryID
                                WHERE p.IsActive = 1";

                // Add filters if specified
                if (!string.IsNullOrEmpty(currentCategory) && currentCategory != "0")
                {
                    query += " AND p.CategoryID = @CategoryID";
                }

                if (!string.IsNullOrEmpty(currentSearch))
                {
                    query += " AND (p.ProductName LIKE @Search OR p.Description LIKE @Search)";
                }

                query += " ORDER BY p.ProductName";

                SqlCommand cmd = new SqlCommand(query, con);

                if (!string.IsNullOrEmpty(currentCategory) && currentCategory != "0")
                {
                    cmd.Parameters.AddWithValue("@CategoryID", currentCategory);
                }

                if (!string.IsNullOrEmpty(currentSearch))
                {
                    cmd.Parameters.AddWithValue("@Search", "%" + currentSearch + "%");
                }

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    products.Add(new Product
                    {
                        ProductID = Convert.ToInt32(reader["ProductID"]),
                        ProductName = reader["ProductName"].ToString(),
                        Description = reader["Description"].ToString(),
                        Price = Convert.ToDecimal(reader["Price"]),
                        Category = reader["CategoryName"].ToString(),
                        ImagePath = reader["ImagePath"].ToString(),
                        StockQuantity = Convert.ToInt32(reader["StockQuantity"])
                    });
                }
            }

            // Calculate pagination
            int totalProducts = products.Count;
            int totalPages = (int)Math.Ceiling((double)totalProducts / PageSize);

            litTotalPages.Text = totalPages.ToString();
            litCurrentPage.Text = currentPage.ToString();

            // Enable/disable pagination buttons
            btnPrev.Enabled = currentPage > 1;
            btnNext.Enabled = currentPage < totalPages;

            // Get products for current page
            var pagedProducts = products
                .Skip((currentPage - 1) * PageSize)
                .Take(PageSize)
                .ToList();

            rptProducts.DataSource = pagedProducts;
            rptProducts.DataBind();
        }

        protected void ddlCategories_SelectedIndexChanged(object sender, EventArgs e)
        {
            currentCategory = ddlCategories.SelectedValue;
            currentPage = 1;
            BindProducts();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            currentSearch = txtSearch.Text.Trim();
            currentPage = 1;
            BindProducts();
        }

        protected void btnPrev_Click(object sender, EventArgs e)
        {
            if (currentPage > 1)
            {
                currentPage--;
                BindProducts();
            }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            int totalPages = int.Parse(litTotalPages.Text);
            if (currentPage < totalPages)
            {
                currentPage++;
                BindProducts();
            }
        }

        protected void rptProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int productId = Convert.ToInt32(e.CommandArgument);

            switch (e.CommandName)
            {
                case "AddToCart":
                    AddToCart(productId);
                    break;
                case "ViewDetails":
                    ViewDetails(productId);
                    break;
                case "AddToWishlist":
                    AddToWishlist(productId);
                    break;
            }
        }

        private void AddToCart(int productId)
        {
            // Check if user is logged in
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Account/LoginForm.aspx?returnUrl=" + Server.UrlEncode(Request.Url.ToString()));
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);
            int quantity = 1; // Default quantity

            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                // Check if product already exists in cart
                string checkQuery = @"SELECT Quantity FROM Cart 
                                    WHERE UserID = @UserID AND ProductID = @ProductID";

                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@UserID", userId);
                checkCmd.Parameters.AddWithValue("@ProductID", productId);

                con.Open();
                object existingQuantity = checkCmd.ExecuteScalar();

                if (existingQuantity != null)
                {
                    // Update quantity if already in cart
                    quantity += Convert.ToInt32(existingQuantity);
                    string updateQuery = @"UPDATE Cart SET Quantity = @Quantity 
                                         WHERE UserID = @UserID AND ProductID = @ProductID";

                    SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                    updateCmd.Parameters.AddWithValue("@Quantity", quantity);
                    updateCmd.Parameters.AddWithValue("@UserID", userId);
                    updateCmd.Parameters.AddWithValue("@ProductID", productId);

                    updateCmd.ExecuteNonQuery();
                }
                else
                {
                    // Add new item to cart
                    string insertQuery = @"INSERT INTO Cart (UserID, ProductID, Quantity, AddedDate)
                                         VALUES (@UserID, @ProductID, @Quantity, GETDATE())";

                    SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                    insertCmd.Parameters.AddWithValue("@UserID", userId);
                    insertCmd.Parameters.AddWithValue("@ProductID", productId);
                    insertCmd.Parameters.AddWithValue("@Quantity", quantity);

                    insertCmd.ExecuteNonQuery();
                }
            }

            ScriptManager.RegisterStartupScript(this, GetType(), "showModal", "$('#cartModal').modal('show');", true);

        }

        private void ViewDetails(int productId)
        {
            Response.Redirect($"~/Public_Pages/ProductList.aspx");
        }

        private void AddToWishlist(int productId)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/LoginForm.aspx?returnUrl=" + Server.UrlEncode(Request.Url.ToString()));
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                // Check if already in wishlist
                string checkQuery = @"SELECT 1 FROM Wishlist 
                                    WHERE UserID = @UserID AND ProductID = @ProductID";

                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@UserID", userId);
                checkCmd.Parameters.AddWithValue("@ProductID", productId);

                con.Open();
                object exists = checkCmd.ExecuteScalar();

                if (exists == null)
                {
                    string insertQuery = @"INSERT INTO Wishlist (UserID, ProductID, AddedDate)
                                         VALUES (@UserID, @ProductID, GETDATE())";

                    SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                    insertCmd.Parameters.AddWithValue("@UserID", userId);
                    insertCmd.Parameters.AddWithValue("@ProductID", productId);

                    insertCmd.ExecuteNonQuery();

                    ScriptManager.RegisterStartupScript(this, GetType(), "addToWishlist",
                        "alert('Product added to wishlist!');", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "alreadyInWishlist",
                        "alert('This product is already in your wishlist!');", true);
                }
            }
        }

        public bool IsInWishlist(int productId)
        {
            if (Session["UserID"] == null) return false;

            int userId = Convert.ToInt32(Session["UserID"]);
            string connectionString = ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT COUNT(*) FROM Wishlist WHERE UserID = @UserID AND ProductID = @ProductID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", userId);
                cmd.Parameters.AddWithValue("@ProductID", productId);

                con.Open();
                int count = (int)cmd.ExecuteScalar();
                return count > 0;
            }
        }

        public string GetStockStatus(int quantity)
        {
            if (quantity > 10)
                return "<span class='in-stock'>In Stock</span>";
            else if (quantity > 0)
                return "<span class='low-stock'>Low Stock</span>";
            else
                return "<span class='out-of-stock'>Out of Stock</span>";
        }
    }

    public class Product
    {
        public int ProductID { get; set; }
        public string ProductName { get; set; }
        public string Description { get; set; }
        public decimal Price { get; set; }
        public string Category { get; set; }
        public string ImagePath { get; set; }
        public int StockQuantity { get; set; }
    }
}