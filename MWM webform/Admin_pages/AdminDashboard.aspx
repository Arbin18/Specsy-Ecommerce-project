<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="AdminDashboard.aspx.cs" Inherits="MWM_webform.Admin_pages.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../css/Admin.css" rel="stylesheet" />
    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="admin-wrap">

        <!-- Sidebar Navigation -->
        <div class="admin-sidebar">
            <div class="sidebar-header">
                <h3><i class="fas fa-user-cog"></i> Admin Panel</h3>
            </div>
            <ul class="sidebar-nav">
                <li class="active">
                    <asp:HyperLink NavigateUrl="~/Admin_pages/AdminDashboard.aspx" runat="server">
                        <i class="fas fa-tachometer-alt"></i> Dashboard
                    </asp:HyperLink>
                </li>
                <li>
                    <asp:HyperLink NavigateUrl="~/Admin_pages/ManageUsers.aspx" runat="server">
                        <i class="fas fa-users"></i> Manage Users
                    </asp:HyperLink>
                </li>
                <li>
                    <asp:HyperLink NavigateUrl="~/Admin_pages/ManageProducts.aspx" runat="server">
                        <i class="fas fa-box-open"></i> Manage Products
                    </asp:HyperLink>
                </li>
                <li>
                    <asp:HyperLink NavigateUrl="~/Admin_pages/ManageOrders.aspx" runat="server">
                        <i class="fas fa-shopping-cart"></i> Manage Orders
                    </asp:HyperLink>
                </li>
                <li>
                    <asp:HyperLink NavigateUrl="~/Admin_pages/ManageCategories.aspx" runat="server">
                        <i class="fas fa-tags"></i> Manage Categories
                    </asp:HyperLink>
                </li>
            </ul>
        </div>

        <div class="admin-container">
        <!-- Main Content Area (your existing dashboard) -->
        <div class="admin-dashboard">
            <h1><i class="fas fa-tachometer-alt"></i> Admin Dashboard</h1>
            
            <!-- Summary Cards -->
            <div class="summary-cards">
                <div class="card">
                    <div class="card-body">
                        <h3>Total Sales</h3>
                        <div class="value"><asp:Literal ID="litTotalSales" runat="server" Text="0" /></div>
                        <div class="icon"><i class="fas fa-dollar-sign"></i></div>
                    </div>
                    <div class="card-footer">
                        <asp:HyperLink NavigateUrl="~/Admin_pages/ManageOrders.aspx" runat="server">View Orders</asp:HyperLink>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-body">
                        <h3>Products</h3>
                        <div class="value"><asp:Literal ID="litProductCount" runat="server" Text="0" /></div>
                        <div class="icon"><i class="fas fa-box-open"></i></div>
                    </div>
                    <div class="card-footer">
                        <asp:HyperLink NavigateUrl="~/Admin_pages/ManageProducts.aspx" runat="server">Manage Products</asp:HyperLink>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-body">
                        <h3>Customers</h3>
                        <div class="value"><asp:Literal ID="litCustomerCount" runat="server" Text="0" /></div>
                        <div class="icon"><i class="fas fa-users"></i></div>
                    </div>
                    <div class="card-footer">
                        <asp:HyperLink NavigateUrl="~/Admin_pages/ManageUsers.aspx" runat="server">Manage Users</asp:HyperLink>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-body">
                        <h3>Pending Orders</h3>
                        <div class="value"><asp:Literal ID="litPendingOrders" runat="server" Text="0" /></div>
                        <div class="icon"><i class="fas fa-shopping-cart"></i></div>
                    </div>
                    <div class="card-footer">
                        <asp:HyperLink NavigateUrl="~/Admin_pages/ManageOrders.aspx?status=Pending" runat="server">Process Orders</asp:HyperLink>
                    </div>
                </div>
            </div>
            
            <!-- Recent Orders -->
            <div class="dashboard-section">
                <h2><i class="fas fa-clock"></i> Recent Orders</h2>
                <asp:GridView ID="gvRecentOrders" runat="server" AutoGenerateColumns="False" 
                    CssClass="dashboard-grid" EmptyDataText="No recent orders">
                    <Columns>
                        <asp:BoundField DataField="OrderID" HeaderText="Order #" />
                        <asp:BoundField DataField="OrderDate" HeaderText="Date" DataFormatString="{0:MMM dd, yyyy}" />
                        <asp:BoundField DataField="CustomerName" HeaderText="Customer" />
                        <asp:BoundField DataField="TotalAmount" HeaderText="Amount" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="Status" HeaderText="Status" />
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:HyperLink NavigateUrl='<%# "~/Admin_pages/ManageOrders.aspx" %>' 
                                    runat="server" CssClass="btn-sm">View</asp:HyperLink>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
            
            <!-- Quick Links -->
            <div class="dashboard-section">
                <h2><i class="fas fa-bolt"></i> Quick Actions</h2>
                <div class="quick-actions">
                    <asp:HyperLink NavigateUrl="~/Admin_pages/AddProduct.aspx" runat="server" CssClass="action-btn">
                        <i class="fas fa-plus-circle"></i> Add New Product
                    </asp:HyperLink>
                    
                    <asp:HyperLink NavigateUrl="~/Admin_pages/AddCategory.aspx" runat="server" CssClass="action-btn">
                        <i class="fas fa-tag"></i> Add Category
                    </asp:HyperLink>
                </div>
            </div>
        </div>
    </div>

  </div>

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const toggleBtn = document.getElementById('sidebarToggle');
            const sidebar = document.querySelector('.admin-sidebar');

            if (toggleBtn && sidebar) {
                toggleBtn.addEventListener('click', function () {
                    sidebar.classList.toggle('open');
                });
            }
        });
    </script>
</asp:Content>