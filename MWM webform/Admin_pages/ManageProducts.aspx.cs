using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.IO;
using System.Web.UI.WebControls;

namespace MWM_webform.Admin_pages
{
    public partial class ManageProducts : System.Web.UI.Page
    {
        private readonly string connectionString = ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProducts();
            }
        }

        private void BindProducts()
        {
            string query = @"SELECT p.ProductID, p.ProductName, p.Price, p.StockQuantity, p.ImagePath, 
                             p.CategoryID, c.CategoryName 
                             FROM Products p 
                             INNER JOIN Categories c ON p.CategoryID = c.CategoryID";

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    SqlDataAdapter da = new SqlDataAdapter(query, con);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvProducts.DataSource = dt;
                    gvProducts.DataBind();
                }
            }
            catch (Exception ex)
            {
                // Log error or show message
            }
        }

        protected void gvProducts_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvProducts.EditIndex = e.NewEditIndex;
            BindProducts();
        }

        protected void gvProducts_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow row = gvProducts.Rows[e.RowIndex];
            int productId = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex].Value);

            string productName = ((TextBox)row.FindControl("txtProductName")).Text;
            int categoryId = Convert.ToInt32(((DropDownList)row.FindControl("ddlCategories")).SelectedValue);
            string priceText = ((TextBox)row.FindControl("txtPrice")).Text;
            string stockQuantityText = ((TextBox)row.FindControl("txtStockQuantity")).Text;

            if (!decimal.TryParse(priceText, out decimal price))
            {
                // Optionally notify user of invalid price
                return;
            }
            if (!int.TryParse(stockQuantityText, out int stockQuantity))
            {
                // Optionally notify user of invalid stock quantity
                return;
            }

            string imagePath = ((HiddenField)row.FindControl("hfCurrentImage")).Value;
            FileUpload fuImage = (FileUpload)row.FindControl("fuImage");

            if (fuImage.HasFile)
            {
                try
                {
                    string fileName = Path.GetFileName(fuImage.FileName);
                    string folderPath = Server.MapPath("~/Images/Products/");
                    if (!Directory.Exists(folderPath))
                    {
                        Directory.CreateDirectory(folderPath);
                    }
                    string uploadPath = Path.Combine(folderPath, fileName);
                    fuImage.SaveAs(uploadPath);
                    imagePath = "~/Images/Products/" + fileName;
                }
                catch (Exception ex)
                {
                    // Handle upload error
                    return;
                }
            }

            string updateQuery = @"UPDATE Products 
                                   SET ProductName=@Name, CategoryID=@CategoryID, 
                                       Price=@Price, StockQuantity=@StockQuantity, ImagePath=@ImagePath 
                                   WHERE ProductID=@ProductID";

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@Name", productName);
                        cmd.Parameters.AddWithValue("@CategoryID", categoryId);
                        cmd.Parameters.AddWithValue("@Price", price);
                        cmd.Parameters.AddWithValue("@StockQuantity", stockQuantity);
                        cmd.Parameters.AddWithValue("@ImagePath", imagePath);
                        cmd.Parameters.AddWithValue("@ProductID", productId);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                // Log or handle DB update error
                return;
            }

            gvProducts.EditIndex = -1;
            BindProducts();
        }

        protected void gvProducts_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int productId = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex].Value);
            string deleteQuery = "DELETE FROM Products WHERE ProductID=@ProductID";

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(deleteQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", productId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                // Log or handle delete error
                return;
            }

            BindProducts();
        }

        protected void gvProducts_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvProducts.EditIndex = -1;
            BindProducts();
        }

        protected void btnAddProduct_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin_pages/AddProduct.aspx");
        }
    }
}
