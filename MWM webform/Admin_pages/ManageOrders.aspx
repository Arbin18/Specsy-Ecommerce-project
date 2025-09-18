<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="ManageOrders.aspx.cs" Inherits="MWM_webform.Admin_pages.ManageOrders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../css/Admin.css" rel="stylesheet" />
    <link href="../css/OrderDetails.css" rel="stylesheet" />
    <script type="text/javascript">


        function showOrderModal(orderId) {
            document.getElementById('<%= orderDetailsModal.ClientID %>').style.display = "block";

        __doPostBack('<%= btnLoadOrder.UniqueID %>', orderId);
    }

    function closeModal() {
        document.getElementById('<%= orderDetailsModal.ClientID %>').style.display = "none";
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="admin-wrap">    
        <div class="admin-sidebar">
            <div class="sidebar-header">
                <h3><i class="fas fa-user-cog"></i> Admin Panel</h3>
            </div>
            <ul class="sidebar-nav">
                <li>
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
                <li class="active">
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
        <h1>Order Management</h1>
        
        <div class="filter-controls">
            <asp:DropDownList ID="ddlOrderStatus" runat="server" AutoPostBack="true" 
                OnSelectedIndexChanged="ddlOrderStatus_SelectedIndexChanged" CssClass="form-control">
                <asp:ListItem Text="--- All Order's Status ---" Value="All" Selected="True" />
                <asp:ListItem Text="Pending" Value="Pending" />
                <asp:ListItem Text="Shipped" Value="Shipped" />
                <asp:ListItem Text="Delivered" Value="Delivered" />
                <asp:ListItem Text="Cancelled" Value="Cancelled" />
            </asp:DropDownList>
        </div>
        
        <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" 
            DataKeyNames="OrderID" CssClass="admin-grid"
            OnRowCommand="gvOrders_RowCommand" OnRowDataBound="gvOrders_RowDataBound">
            <Columns>
                <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                <asp:BoundField DataField="OrderDate" HeaderText="Date" 
                    DataFormatString="{0:MM/dd/yyyy}" />
                <asp:BoundField DataField="CustomerName" HeaderText="Customer" />
                <asp:BoundField DataField="TotalAmount" HeaderText="Total Amt." 
                    DataFormatString="{0:C}" />
                <asp:BoundField DataField="Status" HeaderText="Status" />
                
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnViewOrder" runat="server" Text="View" CssClass="btn-view" CommandName="ViewDetails" CommandArgument='<%# Eval("OrderID") %>' OnClientClick="showOrderModal()" />
                        
                        <asp:DropDownList ID="ddlUpdateStatus" runat="server" CssClass="form-control-sm"
                            AutoPostBack="true" OnSelectedIndexChanged="ddlUpdateStatus_SelectedIndexChanged">
                            <asp:ListItem Text="Update Status" Value="" />
                            <asp:ListItem Text="Shipped" Value="Shipped" />
                            <asp:ListItem Text="Delivered" Value="Delivered" />
                            <asp:ListItem Text="Cancel" Value="Cancelled" />
                        </asp:DropDownList>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>

        <asp:Button ID="btnLoadOrder" runat="server" OnClick="LoadOrderDetails" style="display: none;" />

    
    <!-- Order Details Modal -->
    <div id="orderDetailsModal" class="modal" runat="server" style="display: none;">
        <div class="modal-content">
            <span class="close" onclick="closeModal()">&times;</span>

            <div class="order-details-container">
            <h1>Order Details <asp:Literal ID="litOrderID" runat="server" /></h1>

            <div class="order-status">
                <div class="status-timeline">
                    <div id="stepPending" runat="server" class="status-step">
                        <i class="fas fa-clock"></i>
                        <span>Pending</span>
                    </div>
                    <div id="stepShipped" runat="server" class="status-step">
                        <i class="fas fa-truck"></i>
                        <span>Shipped</span>
                    </div>
                    <div id="stepDelivered" runat="server" class="status-step">
                        <i class="fas fa-check-circle"></i>
                        <span>Delivered</span>
                    </div>
                </div>
            </div>
            <div class="order-sections">
                <div class="order-section">
                    <h2>Order Summary</h2>
                    <div class="summary-details">
                        <div class="detail-row">
                            <span>Order Date:</span>
                            <span><asp:Literal ID="litOrderDate" runat="server" /></span>
                        </div>
                        <div class="detail-row">
                            <span>Status:</span>
                            <span class='status-<asp:Literal ID="litStatusClass" runat="server" />'>
                                <asp:Literal ID="litStatus" runat="server" />
                            </span>
                        </div>
                        <div class="detail-row">
                            <span>Payment Method:</span>
                            <span><asp:Literal ID="litPaymentMethod" runat="server" /></span>
                        </div>
                        <div class="detail-row">
                            <span>Tracking Number:</span>
                            <span><asp:Literal ID="litTrackingNumber" runat="server" /></span>
                        </div>
                    </div>
                </div>

                <div class="order-section">
                    <h2>Shipping Information</h2>
                    <div class="shipping-details">
                        <asp:Literal ID="litShippingAddress" runat="server" />
                    </div>
                </div>

                <div class="order-section">
                    <h2>Order Items</h2>
                    <div class="order-items">
                        <asp:Repeater ID="rptOrderItems" runat="server">
                            <ItemTemplate>
                                <div class="order-item">
                                    <div class="item-image">
                                        <asp:Image ID="imgProduct" runat="server" ImageUrl='<%# Eval("ImagePath") %>' />
                                    </div>
                                    <div class="item-details">
                                        <h3><%# Eval("ProductName") %></h3>
                                        <div class="item-price">Price: <%# Eval("Price", "{0:C}") %></div>
                                        <div class="item-quantity">Quantity: <%# Eval("Quantity") %></div>
                                        <div class="item-total">Total: <%# Eval("TotalPrice", "{0:C}") %></div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>

            <div class="order-totals">
                <div class="total-row">
                    <span>Subtotal:</span>
                    <span><asp:Literal ID="litSubtotal" runat="server" /></span>
                </div>
                <div class="total-row">
                    <span>Shipping:</span>
                    <span><asp:Literal ID="litShippingCost" runat="server" /></span>
                </div>
                <div class="total-row">
                    <span>Tax:</span>
                    <span><asp:Literal ID="litTax" runat="server" /></span>
                </div>
                <div class="total-row grand-total">
                    <span>Grand Total:</span>
                    <span><asp:Literal ID="litGrandTotal" runat="server" /></span>
                </div>
            </div>

            <div class="order-actions">
                <asp:Button ID="btnPrint" runat="server" Text="Print Invoice" CssClass="btn-print" OnClientClick="window.print();" />
            </div>
        </div>
    </div>
    </div>
    </div>
    
</asp:Content>

