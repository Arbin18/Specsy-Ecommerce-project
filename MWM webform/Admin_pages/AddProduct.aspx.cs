using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MWM_webform.Admin_pages
{
    public partial class AddProduct : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
                {
                    Response.Redirect("~/Account/LoginForm.aspx?returnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                if (ddlCategory.SelectedValue == "" || ddlCategory.SelectedValue == "0")
                {
                    ShowMessage("Please select a valid category.", "error");
                    return;
                }

                string imagePath = SaveUploadedImage();

                try
                {
                    using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
                    {
                        string query = @"INSERT INTO Products 
                                         (ProductName, CategoryID, Price, Description, StockQuantity, ImagePath, IsActive, CreatedDate) 
                                         VALUES 
                                         (@ProductName, @CategoryID, @Price, @Description, @StockQuantity, @ImagePath, @IsActive, GETDATE())";

                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@ProductName", txtProductName.Text.Trim());
                            cmd.Parameters.AddWithValue("@CategoryID", ddlCategory.SelectedValue);
                            cmd.Parameters.AddWithValue("@Price", decimal.Parse(txtPrice.Text));
                            cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                            cmd.Parameters.AddWithValue("@StockQuantity", int.Parse(txtStock.Text));
                            cmd.Parameters.AddWithValue("@ImagePath", imagePath);
                            cmd.Parameters.AddWithValue("@IsActive", cbIsActive.Checked);

                            con.Open();
                            cmd.ExecuteNonQuery();

                            ShowMessage("Product added successfully!", "success");
                            ClearForm();
                        }
                    }
                }
                catch (Exception ex)
                {
                    ShowMessage("Error saving product: " + ex.Message, "error");
                }
            }
        }

        private string SaveUploadedImage()
        {
            if (fuProductImage.HasFile)
            {
                try
                {
                    string extension = Path.GetExtension(fuProductImage.FileName);
                    string fileName = Guid.NewGuid().ToString() + extension;
                    string folderPath = Server.MapPath("~/Images/Products/");

                    if (!Directory.Exists(folderPath))
                        Directory.CreateDirectory(folderPath);

                    string fullPath = Path.Combine(folderPath, fileName);
                    fuProductImage.SaveAs(fullPath);

                    return "~/Images/Products/" + fileName;
                }
                catch (Exception ex)
                {
                    ShowMessage("Error saving image: " + ex.Message, "error");
                    return string.Empty;
                }
            }

            return "~/Images/Products/default.png";
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin_pages/Products.aspx");
        }

        protected void ValidateImage(object source, ServerValidateEventArgs args)
        {
            if (fuProductImage.HasFile)
            {
                string ext = Path.GetExtension(fuProductImage.FileName).ToLower();
                args.IsValid = (ext == ".jpg" || ext == ".jpeg" || ext == ".png");
            }
            else
            {
                args.IsValid = true;
            }
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "message " + type;
            lblMessage.Visible = true;
        }

        private void ClearForm()
        {
            txtProductName.Text = "";
            txtDescription.Text = "";
            txtPrice.Text = "";
            txtStock.Text = "";
            cbIsActive.Checked = true;
        }
    }
}
