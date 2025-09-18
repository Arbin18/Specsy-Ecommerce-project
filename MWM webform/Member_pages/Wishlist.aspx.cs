using MWM_webform.Public_pages;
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
    public partial class Wishlist : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Account/LoginForm.aspx");
            }

            if (!IsPostBack)
            {
                BindWishlist();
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

                BindWishlist();
            }
        }

    }
}