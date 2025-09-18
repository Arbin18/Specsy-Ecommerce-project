<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="OrderDetails.aspx.cs" Inherits="MWM_webform.Public_pages.OrderDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../css/OrderDetails.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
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
                                <div class="item-review">
                                    <asp:Button ID="btnReview" runat="server" Text="Write Review"
                                        CommandArgument='<%# Eval("ProductID") %>'
                                        OnClick="btnReview_Click" CssClass="btn-review" />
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
</asp:Content>
