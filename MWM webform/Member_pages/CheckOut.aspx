<%@ Page Title="Checkout" Language="C#" MasterPageFile="~/HeaderFooter.Master" AutoEventWireup="true" CodeBehind="CheckOut.aspx.cs" Inherits="MWM_webform.Member_pages.CheckOut" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../css/CheckOut.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css" />

    
    <script type="text/javascript">
        function showSuccessModal() {
            document.getElementById('<%= orderConfirmationModal.ClientID %>').style.display = "block";
        }

        function closeModal() {
            document.getElementById('<%= orderConfirmationModal.ClientID %>').style.display = "none";
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="checkout-container">
        <div class="checkout-content">
            <div class="checkout-form">
                <h2>Shipping Information</h2>
                
                <div class="form-group">
                    <asp:Label ID="lblFullName" runat="server" AssociatedControlID="txtFullName" Text="Full Name"></asp:Label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName"
                        ErrorMessage="Full name is required" Display="Dynamic" CssClass="error-message"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <asp:Label ID="lblEmail" runat="server" AssociatedControlID="txtEmail" Text="Email"></asp:Label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" required="true"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                        ErrorMessage="Email is required" Display="Dynamic" CssClass="error-message"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ErrorMessage="Invalid email format" Display="Dynamic" CssClass="error-message"></asp:RegularExpressionValidator>
                </div>

                <div class="form-group">
                    <asp:Label ID="lblPhone" runat="server" AssociatedControlID="txtPhone" Text="Phone Number"></asp:Label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone"
                        ErrorMessage="Phone number is required" Display="Dynamic" CssClass="error-message"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <asp:Label ID="lblAddress" runat="server" AssociatedControlID="txtAddress" Text="Shipping Address"></asp:Label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" required="true"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress"
                        ErrorMessage="Address is required" Display="Dynamic" CssClass="error-message"></asp:RequiredFieldValidator>
                </div>

                <div class="form-row">
                    <div class="form-group col-md-6">
                        <asp:Label ID="lblCity" runat="server" AssociatedControlID="txtCity" Text="City"></asp:Label>
                        <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity"
                            ErrorMessage="City is required" Display="Dynamic" CssClass="error-message"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group col-md-6">
                        <asp:Label ID="lblState" runat="server" AssociatedControlID="txtState" Text="State/Province"></asp:Label>
                        <asp:TextBox ID="txtState" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvState" runat="server" ControlToValidate="txtState"
                            ErrorMessage="State is required" Display="Dynamic" CssClass="error-message"></asp:RequiredFieldValidator>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group col-md-6">
                        <asp:Label ID="lblZipCode" runat="server" AssociatedControlID="txtZipCode" Text="Zip/Postal Code"></asp:Label>
                        <asp:TextBox ID="txtZipCode" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvZipCode" runat="server" ControlToValidate="txtZipCode"
                            ErrorMessage="Zip code is required" Display="Dynamic" CssClass="error-message"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group col-md-6">
                        <asp:Label ID="lblCountry" runat="server" AssociatedControlID="ddlCountry" Text="Country"></asp:Label>
                        <asp:DropDownList ID="ddlCountry" runat="server" CssClass="form-control" required="true">
                            <asp:ListItem Value="">Select Country</asp:ListItem>
                            <asp:ListItem Value="NP">Nepal</asp:ListItem>
                            <asp:ListItem Value="IN">India</asp:ListItem>
                            <asp:ListItem Value="US">United States</asp:ListItem>
                            <asp:ListItem Value="CA">Canada</asp:ListItem>
                            <asp:ListItem Value="UK">United Kingdom</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvCountry" runat="server" ControlToValidate="ddlCountry"
                            InitialValue="" ErrorMessage="Country is required" Display="Dynamic" CssClass="error-message"></asp:RequiredFieldValidator>
                    </div>
                </div>

                <h2>Payment Method</h2>
                
                <div class="payment-methods">
                    <div class="payment-method">
                        <asp:RadioButton ID="rbCashOnDelivery" runat="server" GroupName="PaymentMethod" Checked="true" CssClass="payment-radio" />
                        <label for="rbCashOnDelivery">Cash on Delivery</label>
                    </div>
                    <div class="payment-method">
                        <asp:RadioButton ID="rbPayPal" runat="server" GroupName="PaymentMethod" CssClass="payment-radio" />
                        <label for="rbPayPal">PayPal</label>
                    </div>
                </div>
                
                <div class="form-group">
                    <asp:CheckBox ID="cbSaveInfo" runat="server" CssClass="form-check" />
                    <label for="cbSaveInfo">Save this information for next time</label>
                </div>
            </div>

            <div class="order-summary">
                <h2>Order Summary</h2>
                <asp:Repeater ID="rptOrderItems" runat="server">
                    <ItemTemplate>
                        <div class="order-item">
                            <div class="item-image">
                                <asp:Image ID="imgProduct" runat="server" ImageUrl='<%# Eval("ImagePath") %>' />
                            </div>
                            <div class="item-details">
                                <h4><%# Eval("ProductName") %></h4>
                                <p>Quantity: <%# Eval("Quantity") %></p>
                                <p class="price"><%# Eval("Price", "{0:C}") %></p>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <div class="summary-totals">
                    <div class="summary-row">
                        <span>Subtotal:</span>
                        <span><asp:Literal ID="litSubtotal" runat="server" /></span>
                    </div>
                    <div class="summary-row">
                        <span>Shipping:</span>
                        <span><asp:Literal ID="litShipping" runat="server" /></span>
                    </div>
                    <div class="summary-row">
                        <span>Tax:</span>
                        <span><asp:Literal ID="litTax" runat="server" /></span>
                    </div>
                    <div class="summary-row total">
                        <span>Total:</span>
                        <span><asp:Literal ID="litTotal" runat="server" /></span>
                    </div>
                </div>

                <asp:Button ID="btnPlaceOrder" runat="server" Text="Place Order" 
                CssClass="btn-place-order" OnClick="btnPlaceOrder_Click" 
                CausesValidation="true" />

                <div class="mt-3">
                            <asp:HyperLink ID="lnkBackToCart" runat="server" Text="Back to Cart" NavigateUrl="~/Member_pages/Cart.aspx"
                                CssClass="btn btn-outline-secondary btn-block"></asp:HyperLink>
                        </div>

            </div>
        </div>
    </div>

       <!-- Order Confirmation Modal -->
    <div id="orderConfirmationModal" class="modal" runat="server" style="display: none;">
        <div class="modal-content">
            <span class="close" onclick="closeModal()">&times;</span>

            <div class="order-confirmation-container">
                <div class="confirmation-header">
                    <i class="fas fa-check-circle confirmation-icon"></i>
                    <h1>Order Placed Successfully!</h1>
                    <p>A confirmation email has also been sent to your email address.</p>
                </div>

                <div class="confirmation-details">
                    <div class="detail-group">
                        <h2>Order Summary</h2>
                        <div class="detail-row">
                            <span>Order Number:</span>
                            <strong><asp:Literal ID="litConfirmationOrderId" runat="server" /></strong>
                        </div>
                        <div class="detail-row">
                            <span>Date:</span>
                            <span><asp:Literal ID="litConfirmationDate" runat="server" /></span>
                        </div>
                        <div class="detail-row">
                            <span>Payment Method:</span>
                            <span><asp:Literal ID="litConfirmationPayment" runat="server" /></span>
                        </div>
                    </div>

                    <div class="detail-group">
                        <h2>Delivery Information</h2>
                        <div class="shipping-address">
                            <asp:Literal ID="litConfirmationShipping" runat="server" />
                        </div>
                        <div class="detail-row">
                            <span>Estimated Delivery:</span>
                            <span><%= DateTime.Now.AddDays(3).ToString("MMMM dd, yyyy") %></span>
                        </div>
                    </div>

                    <div class="detail-group">
                        <h2>Order Total</h2>
                        <div class="detail-row">
                            <span>Subtotal:</span>
                            <span><asp:Literal ID="litConfirmationSubtotal" runat="server" /></span>
                        </div>
                        <div class="detail-row">
                            <span>Shipping:</span>
                            <span><asp:Literal ID="litConfirmationShippingFee" runat="server" /></span>
                        </div>
                        <div class="detail-row">
                            <span>Tax:</span>
                            <span><asp:Literal ID="litConfirmationTax" runat="server" /></span>
                        </div>
                        <div class="detail-row grand-total">
                            <span>Total:</span>
                            <span><asp:Literal ID="litConfirmationTotal" runat="server" /></span>
                        </div>
                    </div>
                </div>

                <div class="confirmation-actions">
                    <asp:HyperLink ID="lnkViewOrders" runat="server" 
                        NavigateUrl="~/Member_pages/UserProfile.aspx" 
                        CssClass="btn btn-primary">
                        <i class="fas fa-list"></i> View My Orders
                    </asp:HyperLink>
                    <asp:HyperLink ID="lnkContinueShopping" runat="server" 
                        NavigateUrl="~/Public_pages/ProductList.aspx" 
                        CssClass="btn btn-outline-secondary">
                        <i class="fas fa-shopping-bag"></i> Continue Shopping
                    </asp:HyperLink>
                </div>
            </div>
        </div>
    </div>
</asp:Content>