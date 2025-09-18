<%@ Page Title="Shopping Cart" Language="C#" MasterPageFile="~/HeaderFooter.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="MWM_webform.Member_pages.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../css/Cart.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="cart-container">
        <h1>Your Shopping Cart</h1>
        
        <asp:Panel ID="pnlCartItems" runat="server" Visible="false">
            <div class="cart-items">
                <asp:Repeater ID="rptCartItems" runat="server" OnItemCommand="rptCartItems_ItemCommand">
                    <HeaderTemplate>
                        <div class="cart-header">
                            <div class="header-product">Product</div>
                            <div class="header-price">Price</div>
                            <div class="header-quantity">Quantity</div>
                            <div class="header-total">Total</div>
                            <div class="header-actions">Actions</div>
                        </div>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div class="cart-item">
                            <div class="item-product">
                                <asp:Image ID="imgProduct" runat="server" ImageUrl='<%# Eval("ImagePath") %>' CssClass="item-image" />
                                <div class="item-details">
                                    <h4><%# Eval("ProductName") %></h4>
                                </div>
                            </div>
                            <div class="item-price"><%# Eval("Price", "{0:C}") %></div>
                            <div class="item-quantity">
                                <asp:TextBox ID="txtQuantity" runat="server" Text='<%# Eval("Quantity") %>' 
                                    TextMode="Number" min="1" CssClass="quantity-input" />
                                <asp:Button ID="btnUpdate" runat="server" Text="Update" CommandName="UpdateItem" 
                                    CommandArgument='<%# Eval("CartItemID") %>' CssClass="btn-update" />
                            </div>
                            <div class="item-total"><%# Eval("TotalPrice", "{0:C}") %></div>
                            <div class="item-actions">
                                <asp:Button ID="btnRemove" runat="server" Text="×" CommandName="RemoveItem" 
                                    CommandArgument='<%# Eval("CartItemID") %>' CssClass="btn-remove" />
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <div class="cart-summary">
                <div class="summary-section">
                    <h3>Order Summary</h3>
                    <div class="summary-row">
                        <span>Subtotal:</span>
                        <span id="mainSubtotal"><asp:Literal ID="litSubtotal" runat="server" /></span>
                    </div>
                    <div class="summary-row">
                        <span>Shipping:</span>
                        <span id="mainShipping"><asp:Literal ID="litShipping" runat="server" /></span>
                    </div>
                    <div class="summary-row">
                        <span>Tax:</span>
                        <span id="mainTax"><asp:Literal ID="litTax" runat="server" /></span>
                    </div>
                    <div class="summary-row total">
                        <span>Total:</span>
                        <span id="mainTotal"><asp:Literal ID="litTotal" runat="server" /></span>
                    </div>
                </div>

                <div class="checkout-actions">
                    <asp:Button ID="btnContinueShopping" runat="server" Text="Continue Shopping" 
                        CssClass="btn-continue" OnClick="btnContinueShopping_Click" />
                    <asp:Button ID="btnCheckout" runat="server" Text="Proceed to Checkout" 
                        CssClass="btn-checkout" OnClientClick="showCheckoutModal(); return false;" />
                </div>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlEmptyCart" runat="server" Visible="false" CssClass="empty-cart">
            <i class="fas fa-shopping-cart"></i>
            <h2>Your cart is empty</h2>
            <p>Looks like you haven't added any items to your cart yet</p>
            <asp:Button ID="btnBrowseProducts" runat="server" Text="Browse Products" 
                CssClass="btn-browse" OnClick="btnBrowseProducts_Click" />
        </asp:Panel>

        <!-- checkout modal-->
        <div id="checkoutModal" class="checkout-modal">
            <div class="checkout-modal-content">
                <span class="checkout-modal-close" onclick="closeCheckoutModal()">&times;</span>
                <h2>Confirm Checkout</h2>
                <p>You're about to proceed with your order. Would you like to continue?</p>
                
                <div class="order-summary">
                    <h3>Order Summary</h3>
                    <div class="summary-row">
                        <span>Subtotal:</span>
                        <span id="modalSubtotal"><asp:Literal ID="litModalSubtotal" runat="server" /></span>
                    </div>
                    <div class="summary-row">
                        <span>Shipping:</span>
                        <span id="modalShipping"><asp:Literal ID="litModalShipping" runat="server" /></span>
                    </div>
                    <div class="summary-row">
                        <span>Tax:</span>
                        <span id="modalTax"><asp:Literal ID="litModalTax" runat="server" /></span>
                    </div>
                    <div class="summary-row total">
                        <span>Total:</span>
                        <span id="modalTotal"><asp:Literal ID="litModalTotal" runat="server" /></span>
                    </div>
                </div>
                
                <asp:Button ID="btnConfirmCheckout" runat="server" Text="Confirm Checkout" 
                    CssClass="checkout-btn" OnClick="btnCheckout_Click" />
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function showCheckoutModal() {
            // Update modal with current totals
            document.getElementById('modalSubtotal').innerText =
                document.getElementById('mainSubtotal').innerText;
            document.getElementById('modalShipping').innerText =
                document.getElementById('mainShipping').innerText;
            document.getElementById('modalTax').innerText =
                document.getElementById('mainTax').innerText;
            document.getElementById('modalTotal').innerText =
                document.getElementById('mainTotal').innerText;

            // Show modal
            document.getElementById('checkoutModal').style.display = 'block';
        }

        function closeCheckoutModal() {
            document.getElementById('checkoutModal').style.display = 'none';
        }

        // Close modal when clicking outside of it
        window.onclick = function (event) {
            var modal = document.getElementById('checkoutModal');
            if (event.target == modal) {
                closeCheckoutModal();
            }
        }
    </script>

</asp:Content>