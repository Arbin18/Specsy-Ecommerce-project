<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="ProductList.aspx.cs" Inherits="MWM_webform.Public_pages.ProductList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../css/ProductList.css" rel="stylesheet" />
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="catalog-container">
        <h1>Eyewear Collection</h1>
        
        <div class="catalog-filters">
            <asp:DropDownList ID="ddlCategories" runat="server" AutoPostBack="true" 
                OnSelectedIndexChanged="ddlCategories_SelectedIndexChanged" CssClass="filter-dropdown">
            </asp:DropDownList>
            
            <asp:TextBox ID="txtSearch" runat="server" placeholder="Search products..." CssClass="search-box"></asp:TextBox>
            <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" CssClass="search-btn" />
        </div>

        <div class="product-grid">
            <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
                <ItemTemplate>
                    <div class="product-card">
                        <div class="product-image-container">
                            <asp:Image ID="imgProduct" runat="server" ImageUrl='<%# Eval("ImagePath") %>' CssClass="product-image" 
                                AlternateText='<%# Eval("ProductName") %>' />
                        </div>
                        <div class="product-info">
                            <h3><%# Eval("ProductName") %></h3>
                            <div class="category"><%# Eval("Category") %></div>
                            <div class="price"><%# Eval("Price", "{0:C}") %></div>
                            <div class="stock-status"><%# GetStockStatus((int)Eval("StockQuantity")) %></div>
                            <div class="product-actions">
                                <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" 
                                    CommandName="AddToCart" CommandArgument='<%# Eval("ProductID") %>' 
                                    CssClass="btn-cart" Enabled='<%# (int)Eval("StockQuantity") > 0 %>' />
                                <asp:Button ID="btnViewDetails" runat="server" Text="Details" 
                                    CommandName="ViewDetails" CommandArgument='<%# Eval("ProductID") %>' 
                                    CssClass="btn-details" />
                                <asp:Button ID="btnAddToWishlist" runat="server" Text='<%# IsInWishlist(Convert.ToInt32(Eval("ProductID"))) ? "♥" : "♡" %>'
                                    Class='<%# "wishlist-btn " + (IsInWishlist(Convert.ToInt32(Eval("ProductID"))) ? "added" : "") %>'
                                    CommandName="AddToWishlist" CommandArgument='<%# Eval("ProductID") %>' 
                                    CssClass="btn-wishlist wishlist-btn" UseSubmitBehavior="false"/>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            
            <asp:Label ID="lblNoProducts" runat="server" Text="No products found matching your criteria." 
                CssClass="no-products" Visible="false"></asp:Label>
        </div>

        <div class="pagination">
            <asp:Button ID="btnPrev" runat="server" Text="Previous" OnClick="btnPrev_Click" Enabled="false" />
            <span class="page-info">Page <asp:Literal ID="litCurrentPage" runat="server" /> of <asp:Literal ID="litTotalPages" runat="server" /></span>
            <asp:Button ID="btnNext" runat="server" Text="Next" OnClick="btnNext_Click" Enabled="false" />
        </div>
    </div>

    <div class="modal fade" id="cartModal" tabindex="-1" role="dialog" aria-labelledby="cartModalLabel" aria-hidden="true">
      <div class="modal-dialog" role="document">
        <div class="modal-content rounded">
          <div class="modal-header">
            <h5 class="modal-title" id="cartModalLabel">Success</h5>
            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
              <span aria-hidden="true">&times;</span>
            </button>
          </div>
          <div class="modal-body">
            Product added to cart!
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-primary" data-dismiss="modal">OK</button>
          </div>
        </div>
      </div>
</div>

    <script>
        $(document).ready(function () {

            $('.product-grid').on('click', '.wishlist-btn', function () {
                $(this).addClass('wishlist-added');
            });
        });
    </script>

</asp:Content>