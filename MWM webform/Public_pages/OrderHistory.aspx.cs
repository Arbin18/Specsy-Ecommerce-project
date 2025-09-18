using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MWM_webform.Public_Pages
{
    public partial class OrderHistory : Page
    {
        private int currentPage
        {
            get => ViewState["CurrentPage"] != null ? (int)ViewState["CurrentPage"] : 1;
            set => ViewState["CurrentPage"] = value;
        }

        private string currentStatusFilter
        {
            get => ViewState["StatusFilter"]?.ToString() ?? "All";
            set => ViewState["StatusFilter"] = value;
        }

        private DateTime? fromDate
        {
            get => ViewState["FromDate"] as DateTime?;
            set => ViewState["FromDate"] = value;
        }

        private DateTime? toDate
        {
            get => ViewState["ToDate"] as DateTime?;
            set => ViewState["ToDate"] = value;
        }

        private const int PageSize = 10;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("~/LoginForm.aspx?returnUrl=" + Server.UrlEncode(Request.Url.ToString()));
                    return;
                }

                txtFromDate.Text = DateTime.Now.AddMonths(-3).ToString("yyyy-MM-dd");
                txtToDate.Text = DateTime.Now.ToString("yyyy-MM-dd");

                fromDate = DateTime.Now.AddMonths(-3);
                toDate = DateTime.Now;

                BindOrders();
            }
        }

        private void BindOrders()
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            DataTable dtOrders = new DataTable();

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                string query = @"SELECT OrderID, OrderDate, TotalAmount, Status FROM Orders WHERE UserID = @UserID";

                if (currentStatusFilter != "All") query += " AND Status = @Status";
                if (fromDate.HasValue) query += " AND OrderDate >= @FromDate";
                if (toDate.HasValue) query += " AND OrderDate <= @ToDate";

                query += " ORDER BY OrderDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", userId);
                if (currentStatusFilter != "All") cmd.Parameters.AddWithValue("@Status", currentStatusFilter);
                if (fromDate.HasValue) cmd.Parameters.AddWithValue("@FromDate", fromDate.Value);
                if (toDate.HasValue) cmd.Parameters.AddWithValue("@ToDate", toDate.Value.AddDays(1));

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dtOrders);
            }

            int totalRecords = dtOrders.Rows.Count;
            int totalPages = (int)Math.Ceiling((double)totalRecords / PageSize);

            litTotalPages.Text = totalPages.ToString();
            litCurrentPage.Text = currentPage.ToString();

            btnPrevPage.Enabled = currentPage > 1;
            btnNextPage.Enabled = currentPage < totalPages;

            DataTable pagedDt = dtOrders.Clone();
            int startIndex = (currentPage - 1) * PageSize;
            int endIndex = Math.Min(startIndex + PageSize, totalRecords);

            for (int i = startIndex; i < endIndex; i++)
            {
                pagedDt.ImportRow(dtOrders.Rows[i]);
            }

            gvOrders.DataSource = pagedDt;
            gvOrders.DataBind();
        }

        protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            currentStatusFilter = ddlStatusFilter.SelectedValue;
            currentPage = 1;
            BindOrders();
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            if (DateTime.TryParse(txtFromDate.Text, out DateTime from)) fromDate = from; else fromDate = null;
            if (DateTime.TryParse(txtToDate.Text, out DateTime to)) toDate = to; else toDate = null;
            currentPage = 1;
            BindOrders();
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int orderId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ViewOrder")
            {
                Response.Redirect($"OrderDetails.aspx?id={orderId}");
            }
            else if (e.CommandName == "Reorder")
            {
                ReorderItems(orderId);
            }
        }

        private void ReorderItems(int orderId)
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            List<Tuple<int, int>> items = new List<Tuple<int, int>>();

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["SpecsyConnection"].ConnectionString))
            {
                con.Open();

                SqlCommand getItemsCmd = new SqlCommand("SELECT ProductID, Quantity FROM OrderDetails WHERE OrderID = @OrderID", con);
                getItemsCmd.Parameters.AddWithValue("@OrderID", orderId);

                using (SqlDataReader reader = getItemsCmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        items.Add(new Tuple<int, int>(reader.GetInt32(0), reader.GetInt32(1)));
                    }
                }

                SqlCommand createOrderCmd = new SqlCommand(@"INSERT INTO Orders (UserID, TotalAmount, Status, PaymentMethod, ShippingAddress) 
                    SELECT @UserID, 0, 'Pending', 'Credit Card', ShippingAddress FROM Orders WHERE OrderID = @OrderID;
                    SELECT SCOPE_IDENTITY();", con);

                createOrderCmd.Parameters.AddWithValue("@UserID", userId);
                createOrderCmd.Parameters.AddWithValue("@OrderID", orderId);
                int newOrderId = Convert.ToInt32(createOrderCmd.ExecuteScalar());

                decimal newTotal = 0;
                foreach (var item in items)
                {
                    int productId = item.Item1;
                    int quantity = item.Item2;

                    SqlCommand priceCmd = new SqlCommand("SELECT Price FROM Products WHERE ProductID = @ProductID", con);
                    priceCmd.Parameters.AddWithValue("@ProductID", productId);
                    decimal price = Convert.ToDecimal(priceCmd.ExecuteScalar());

                    SqlCommand addItemCmd = new SqlCommand("INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Price) VALUES (@OrderID, @ProductID, @Quantity, @Price)", con);
                    addItemCmd.Parameters.AddWithValue("@OrderID", newOrderId);
                    addItemCmd.Parameters.AddWithValue("@ProductID", productId);
                    addItemCmd.Parameters.AddWithValue("@Quantity", quantity);
                    addItemCmd.Parameters.AddWithValue("@Price", price);
                    addItemCmd.ExecuteNonQuery();

                    newTotal += price * quantity;
                }

                SqlCommand updateTotalCmd = new SqlCommand("UPDATE Orders SET TotalAmount = @TotalAmount WHERE OrderID = @OrderID", con);
                updateTotalCmd.Parameters.AddWithValue("@TotalAmount", newTotal);
                updateTotalCmd.Parameters.AddWithValue("@OrderID", newOrderId);
                updateTotalCmd.ExecuteNonQuery();
            }

            ScriptManager.RegisterStartupScript(this, GetType(), "reorderSuccess", "alert('Order has been recreated in your cart!');", true);
        }

        protected void btnPrevPage_Click(object sender, EventArgs e)
        {
            if (currentPage > 1)
            {
                currentPage--;
                BindOrders();
            }
        }

        protected void btnNextPage_Click(object sender, EventArgs e)
        {
            int totalPages = int.Parse(litTotalPages.Text);
            if (currentPage < totalPages)
            {
                currentPage++;
                BindOrders();
            }
        }
    }
}
