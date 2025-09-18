using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MWM_webform.Admin_pages
{
    public partial class ManageCategories : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCategories();
            }
        }

        private void BindCategories()
        {
            string query = "SELECT CategoryID, CategoryName FROM Categories";

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvCategories.DataSource = dt;
                gvCategories.DataBind();
            }
        }

        protected void btnAddCategory_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string insertQuery = "INSERT INTO Categories (CategoryName) VALUES (@CategoryName)";

                using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand(insertQuery, con);
                    cmd.Parameters.AddWithValue("@CategoryName", txtNewCategory.Text.Trim());

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                txtNewCategory.Text = "";
                BindCategories();
            }
        }

        protected void gvCategories_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvCategories.EditIndex = e.NewEditIndex;
            BindCategories();
        }

        protected void gvCategories_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow row = gvCategories.Rows[e.RowIndex];
            int categoryId = Convert.ToInt32(gvCategories.DataKeys[e.RowIndex].Value);
            string categoryName = ((TextBox)row.FindControl("txtCategoryName")).Text;

            string updateQuery = "UPDATE Categories SET CategoryName=@CategoryName WHERE CategoryID=@CategoryID";

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                SqlCommand cmd = new SqlCommand(updateQuery, con);
                cmd.Parameters.AddWithValue("@CategoryName", categoryName);
                cmd.Parameters.AddWithValue("@CategoryID", categoryId);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            gvCategories.EditIndex = -1;
            BindCategories();
        }

        protected void gvCategories_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int categoryId = Convert.ToInt32(gvCategories.DataKeys[e.RowIndex].Value);

            // First check if any products reference this category
            string checkQuery = "SELECT COUNT(*) FROM Products WHERE CategoryID=@CategoryID";
            string deleteQuery = "DELETE FROM Categories WHERE CategoryID=@CategoryID";

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@CategoryID", categoryId);

                con.Open();
                int productCount = (int)checkCmd.ExecuteScalar();

                if (productCount > 0)
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert",
                        "alert('Cannot delete category with associated products.');", true);
                    return;
                }

                SqlCommand deleteCmd = new SqlCommand(deleteQuery, con);
                deleteCmd.Parameters.AddWithValue("@CategoryID", categoryId);
                deleteCmd.ExecuteNonQuery();
            }

            BindCategories();
        }

        protected void gvCategories_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvCategories.EditIndex = -1;
            BindCategories();
        }

    }
}