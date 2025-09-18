using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MWM_webform.Admin_pages
{
    public partial class AddCategory : System.Web.UI.Page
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
                string imagePath = SaveUploadedImage();

                try
                {
                    using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
                    {
                        string query = @"INSERT INTO Categories 
                                (CategoryName, Description, ParentCategoryID, ImagePath, CreatedDate) 
                                 VALUES 
                                (@CategoryName, @Description, @ParentCategoryID, @ImagePath, GETDATE())";

                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@CategoryName", txtCategoryName.Text.Trim());
                            cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());

                            if (!string.IsNullOrEmpty(ddlParentCategory.SelectedValue))
                                cmd.Parameters.AddWithValue("@ParentCategoryID", ddlParentCategory.SelectedValue);
                            else
                                cmd.Parameters.AddWithValue("@ParentCategoryID", DBNull.Value);

                            cmd.Parameters.AddWithValue("@ImagePath", imagePath);

                            con.Open();
                            cmd.ExecuteNonQuery();

                            ShowMessage("Category added successfully!", "success");
                            ClearForm();
                        }
                    }
                }
                catch (Exception ex)
                {
                    ShowMessage("Error saving category: " + ex.Message, "error");
                    // Log error if needed
                }
            }
        }


        private string SaveUploadedImage()
        {
            if (fuCategoryImage.HasFile)
            {
                try
                {
                    string fileName = Path.GetFileName(fuCategoryImage.FileName);
                    string folderPath = Server.MapPath("~/Images/Categories/");
                    if (!Directory.Exists(folderPath))
                    {
                        Directory.CreateDirectory(folderPath);
                    }

                    string uploadPath = Path.Combine(folderPath, fileName);
                    fuCategoryImage.SaveAs(uploadPath);
                    return "~/Images/Categories/" + fileName;
                }
                catch (Exception ex)
                {
                    ShowMessage("Error saving image: " + ex.Message, "error");
                    return string.Empty;
                }
            }
            return "~/Images/Categories/default.png"; // fallback image
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin_pages/ManageProducts.aspx");
        }

        protected void ValidateImage(object source, ServerValidateEventArgs args)
        {
            if (fuCategoryImage.HasFile)
            {
                string fileExt = Path.GetExtension(fuCategoryImage.FileName).ToLower();
                args.IsValid = (fileExt == ".jpg" || fileExt == ".jpeg" || fileExt == ".png");
            }
            else
            {
                args.IsValid = true; // optional upload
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
            txtCategoryName.Text = string.Empty;
            txtDescription.Text = string.Empty;
            ddlParentCategory.SelectedIndex = 0;
            fuCategoryImage.Dispose();
        }
    }
}