<%@ Page Language="C#" MasterPageFile="~/HeaderFooter.Master" AutoEventWireup="true" CodeBehind="Wishlist.aspx.cs" Inherits="MWM_webform.Member_pages.Wishlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../css/Wishlist.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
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
</asp:Content>

