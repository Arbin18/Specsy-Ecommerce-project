<%@ Page Title="User Profile" Language="C#" MasterPageFile="~/HeaderFooter.Master" AutoEventWireup="true" 
    CodeBehind="UserProfile.aspx.cs" Inherits="MWM_webform.Member_pages.UserProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../css/UserProfile.css" rel="stylesheet" />
    <link href="../css/OrderHistory.css" rel="stylesheet" />
    <link href="../css/Wishlist.css" rel="stylesheet" />
    <link href="../css/OrderDetails.css" rel="stylesheet" />

    <script>
        function showSection(sectionId) {
            // Hide all sections
            document.querySelectorAll('.section').forEach(section => {
                section.classList.remove('active');
            });

            // Show selected section
            document.getElementById(sectionId).classList.add('active');

            // Update tab active states
            document.querySelectorAll('.tab').forEach(tab => {
                tab.classList.remove('active');
            });

            // Update sidebar active states
            document.querySelectorAll('.sidebar a').forEach(link => {
                link.classList.remove('active');
            });

            // Set active states based on section
            if (sectionId === 'profile-section') {
                document.querySelector('.tab[data-section="profile"]').classList.add('active');
                document.querySelector('.sidebar a[data-section="profile"]').classList.add('active');
            }
            else if (sectionId === 'password-change-section') {
                document.querySelector('.tab[data-section="password"]').classList.add('active');
                document.querySelector('.sidebar a[data-section="password"]').classList.add('active');
            }
            else if (sectionId === 'order-history-section') {
                document.querySelector('.tab[data-section="orders"]').classList.add('active');
                document.querySelector('.sidebar a[data-section="orders"]').classList.add('active');
            }
            else if (sectionId === 'order-details-section') {
                document.querySelector('.tab[data-section="order-details"]').classList.add('active');
                document.querySelector('.sidebar a[data-section="orders"]').classList.add('active');
            }
            else if (sectionId === 'wishlist-section') {
                document.querySelector('.tab[data-section="wishlist"]').classList.add('active');
                document.querySelector('.sidebar a[data-section="wishlist"]').classList.add('active');
            }

            // Update URL without reloading
            const url = new URL(window.location);
            if (sectionId === 'profile-section') {
                url.searchParams.delete('tab');
            } else if (sectionId === 'password-change-section') {
                url.searchParams.set('tab', 'password');
            } else if (sectionId === 'order-history-section') {
                url.searchParams.set('tab', 'orders');
            } else if (sectionId === 'order-details-section') {
                url.searchParams.set('tab', 'orders details');
            } else if (sectionId === 'wishlist-section') {
                url.searchParams.set('tab', 'wishlist');
            }
            history.pushState({}, '', url);
        }

        document.addEventListener('DOMContentLoaded', function () {
            // Check URL parameters to determine which section to show initially
            const urlParams = new URLSearchParams(window.location.search);
            const tabParam = urlParams.get('tab');
            const hasOrderId = window.location.search.includes('orderId');

            if (hasOrderId) {
                showSection('order-details-section');
            } else if (tabParam === 'password') {
                showSection('password-change-section');
            } else if (tabParam === 'orders') {
                showSection('order-history-section');
            } else if (tabParam === 'orders details') {
                showSection('order-details-section');
            } else if (tabParam === 'wishlist') {
                showSection('wishlist-section');
            } else {
                showSection('profile-section');
            }

            // Handle back button navigation
            window.addEventListener('popstate', function () {
                const urlParams = new URLSearchParams(window.location.search);
                const tabParam = urlParams.get('tab');

                if (tabParam === 'password') {
                    showSection('password-change-section');
                } else if (tabParam === 'orders') {
                    showSection('order-history-section');
                } else if (tabParam === 'wishlist') {
                    showSection('wishlist-section');
                } else {
                    showSection('profile-section');
                }
            });
        });
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="profile-container">
        <!-- Sidebar Navigation -->
        <div class="sidebar">
            <h3>My Account</h3>
            <a href="javascript:showSection('profile-section')" data-section="profile" class="active">Profile</a>
            <a href="javascript:showSection('password-change-section')" data-section="password">Change Password</a>
            <a href="javascript:showSection('order-history-section')" data-section="orders">Order History</a>
            <a href="javascript:showSection('wishlist-section')" data-section="wishlist">My Wishlist</a>
           
        </div>

        <!-- Main Content Area -->
        <div class="profile-content">
            <!-- Profile Tabs (for mobile/alternative navigation) -->
            <div class="profile-tabs">
                <div class="tab active" data-section="profile" onclick="showSection('profile-section')">Profile</div>
                <div class="tab" data-section="password" onclick="showSection('password-change-section')">Password</div>
                <div class="tab" data-section="orders" onclick="showSection('order-history-section')">Orders</div>
                <div class="tab" data-section="order-details" onclick="showSection('order-details-section')" style="display:none;">Order Details</div>
                <div class="tab" data-section="wishlist" onclick="showSection('wishlist-section')">WishList</div>
            </div>

            <!-- Profile Section -->
            <div id="profile-section" class="section">
                <h2>User Profile</h2>
                <div class="user-details">
                    <p><strong>Username:</strong> <asp:Label ID="lblUserName" runat="server" Text=""></asp:Label></p>
                    <p><strong>Full Name:</strong> <asp:Label ID="lblFullname" runat="server" Text=""></asp:Label></p>
                    <p><strong>Email:</strong> <asp:Label ID="lblUserEmail" runat="server" Text=""></asp:Label></p>
                    <p><strong>Phone:</strong> <asp:Label ID="lblPhoneNumber" runat="server" Text=""></asp:Label></p>
                    <p><strong>Member Since:</strong> <asp:Label ID="lblJoinDate" runat="server" Text=""></asp:Label></p>
                </div>
            </div>

            <!-- Order History Section -->
            <div id="order-history-section" class="section">
                <h2>Order History</h2>
                
                <!-- Order Filters -->
                <div class="order-filters">
                    <asp:DropDownList ID="ddlStatusFilter" runat="server" AutoPostBack="false" 
                        OnSelectedIndexChanged="ddlStatusFilter_SelectedIndexChanged" CssClass="form-control">
                        <asp:ListItem Text="All Orders" Value="All" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                        <asp:ListItem Text="Shipped" Value="Shipped"></asp:ListItem>
                        <asp:ListItem Text="Delivered" Value="Delivered"></asp:ListItem>
                        <asp:ListItem Text="Cancelled" Value="Cancelled"></asp:ListItem>
                    </asp:DropDownList>
                    
                    <div class="date-range">
                        <asp:TextBox ID="txtFromDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                        <span>to</span>
                        <asp:TextBox ID="txtToDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                        <asp:Button ID="btnFilter" runat="server" Text="Filter" OnClick="btnFilter_Click" CssClass="btn btn-primary"/>
                    </div>
                </div>
                
                <!-- Orders GridView -->
                <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="false" CssClass="orders-grid"
                    OnRowCommand="gvOrders_RowCommand" EmptyDataText="No orders found" ShowHeaderWhenEmpty="true">
                    <Columns>
                        <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                        <asp:BoundField DataField="OrderDate" HeaderText="Date" DataFormatString="{0:MMM dd, yyyy}" />
                        <asp:BoundField DataField="TotalAmount" HeaderText="Amount" DataFormatString="{0:C}" />
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='status-<%# Eval("Status").ToString().ToLower() %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:Button ID="btnView" runat="server" Text="View Details" CommandName="ViewOrder" 
                                    CommandArgument='<%# Eval("OrderID") %>' CssClass="btn-view" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
                
                <!-- Pagination -->
                <div class="pagination">
                    <asp:Button ID="btnPrevPage" runat="server" Text="Previous" OnClick="btnPrevPage_Click" Enabled="false" CssClass="btn" />
                    <span class="page-info">
                        Page <asp:Literal ID="litCurrentPage" runat="server" /> of <asp:Literal ID="litTotalPages" runat="server" />
                    </span>
                    <asp:Button ID="btnNextPage" runat="server" Text="Next" OnClick="btnNextPage_Click" Enabled="false" CssClass="btn" />
                </div>
            </div>

            <!-- Order Details Section -->
            <div id="order-details-section" class="section">
                <asp:Panel ID="pnlOrderDetails" runat="server">
                    <div class="order-details-container">
                        <h1>Order ID <asp:Literal ID="litOrderID" runat="server" /></h1>

                        <!-- Order Status Timeline -->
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
                            <!-- Order Summary -->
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

                            <!-- Shipping Information -->
                            <div class="order-section">
                                <h2>Shipping Information</h2>
                                <div class="shipping-details">
                                    <asp:Literal ID="litShippingAddress" runat="server" />
                                </div>
                            </div>

                            <!-- Order Items -->
                            <div class="order-section">
                                <h2>Order Items</h2>
                                <div class="order-items">
                                    <asp:Repeater ID="rptOrderItems" runat="server">
                                        <ItemTemplate>
                                            <div class="order-item">
                                                <div class="item-image">
                                                    <asp:Image ID="imgProduct" runat="server" ImageUrl='<%# Eval("ImagePath") %>' AlternateText='<%# Eval("ProductName") %>' />
                                                </div>
                                                <div class="item-details">
                                                    <h3><%# Eval("ProductName") %></h3>
                                                    <div class="item-price">Price: <%# Eval("Price", "{0:C}") %></div>
                                                    <div class="item-quantity">Quantity: <%# Eval("Quantity") %></div>
                                                    <div class="item-total">Total: <%# Eval("TotalPrice", "{0:C}") %></div>
                                                </div>
                                                <div class="item-review">
                                                    <asp:Button ID="btnReview" runat="server" Text="Write Review"
                                                        CommandName="ReviewProduct"
                                                        CommandArgument='<%# Eval("ProductID") %>'
                                                        CssClass="btn-review" OnCommand="rptOrderItems_ItemCommand"/>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                            </div>
                        </div>

                        <!-- Order Totals -->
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

                        <!-- Order Actions -->
                        <div class="order-actions">
                            <asp:Button ID="btnPrint" runat="server" Text="Print Invoice" CssClass="btn btn-print" OnClientClick="window.print();" />
                            <asp:Button ID="btnBack" runat="server" Text="Back to Orders" CssClass="btn btn-back" OnClick="btnBack_Click" />
                        </div>
                    </div>
                </asp:Panel>
            </div>


            <!-- Password Change Section -->
            <div id="password-change-section" class="section">
                <div class="password-change-form">
                    <h2>Change Password</h2>
                    <div class="form-group">
                        <label for="txtCurrentPassword">Current Password:</label>
                        <asp:TextBox ID="txtCurrentPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvCurrentPassword" runat="server" 
                            ControlToValidate="txtCurrentPassword" ErrorMessage="Current password is required"
                            Display="Dynamic" CssClass="text-danger"></asp:RequiredFieldValidator>
                    </div>
                    <div class="form-group">
                        <label for="txtNewPassword">New Password:</label>
                        <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server" 
                            ControlToValidate="txtNewPassword" ErrorMessage="New password is required"
                            Display="Dynamic" CssClass="text-danger"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revNewPassword" runat="server"
                            ControlToValidate="txtNewPassword" Display="Dynamic"
                            ErrorMessage="Password must be 6-20 characters"
                            ValidationExpression="^.{6,20}$"
                            CssClass="text-danger"></asp:RegularExpressionValidator>
                    </div>
                    <div class="form-group">
                        <label for="txtConfirmPassword">Confirm New Password:</label>
                        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" 
                            ControlToValidate="txtConfirmPassword" ErrorMessage="Please confirm your new password"
                            Display="Dynamic" CssClass="text-danger"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvConfirmPassword" runat="server"
                            ControlToValidate="txtConfirmPassword" ControlToCompare="txtNewPassword"
                            ErrorMessage="Passwords do not match" Display="Dynamic"
                            CssClass="text-danger"></asp:CompareValidator>
                    </div>
                    <div class="form-group">
                        <asp:Button ID="btnChangePassword" runat="server" Text="Change Password" 
                            OnClick="btnChangePassword_Click" CssClass="btn btn-primary" />
                        <asp:Label ID="lblPasswordChangeMessage" runat="server" CssClass="text-success" Visible="false"></asp:Label>
                        <asp:Label ID="lblPasswordChangeError" runat="server" CssClass="text-danger" Visible="false"></asp:Label>
                    </div>
                </div>
            </div>

            <div id="wishlist-section" class="section">
                <div class="wishlist-container">
                    <div class="wishlist-header">
                        <h1>Your Wishlist</h1>
                        <p>Save your favorite items for later</p>
                    </div>
    
                    <asp:Label ID="lblMessage" runat="server" CssClass="lblMessage" ForeColor="Red"></asp:Label>
    
                    <div class="wishlist-items">
                        <asp:Repeater ID="rptWishlist" runat="server" OnItemCommand="rptWishlist_ItemCommand">
                            <ItemTemplate>
                                <div class="product-item">
                                    <asp:Image ID="imgProduct" runat="server" 
                                        ImageUrl='<%# Eval("ImagePath") %>' 
                                        AlternateText='<%# Eval("ProductName") %>' />
                                    <h3><%# Eval("ProductName") %></h3>
                                    <p><%# Eval("Description") %></p>
                                    <p class="price">Price: $<%# Eval("Price", "{0:n2}") %></p>
                                    <asp:Button ID="btnRemove" runat="server" 
                                        Text="Remove" 
                                        CommandName="Remove" 
                                        CommandArgument='<%# Eval("ProductID") %>'
                                        CssClass="btnRemove" />
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
        
                        <asp:Panel ID="pnlEmpty" runat="server" CssClass="empty-wishlist" Visible="false">
                            <h3>Your wishlist is empty</h3>
                            <p>You haven't added any items to your wishlist yet.</p>
                            <asp:HyperLink ID="hlBrowse" runat="server" 
                                NavigateUrl="~/Public_pages/Productlist.aspx" 
                                CssClass="btnBrowse">
                                Browse Products
                            </asp:HyperLink>
                        </asp:Panel>
                    </div>
                </div> 
            </div>
    </div>
</asp:Content>