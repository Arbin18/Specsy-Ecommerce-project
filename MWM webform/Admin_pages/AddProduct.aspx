<%@ Page Title="Add Product" Language="C#" MasterPageFile="~/HeaderFooter.Master" AutoEventWireup="true" CodeBehind="AddProduct.aspx.cs" Inherits="MWM_webform.Admin_pages.AddProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../css/Admin.css" rel="stylesheet" />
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
                <li class="active">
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
        <h1><i class="fas fa-plus-circle"></i> Add New Product</h1>
        
        <div class="admin-form">
            <asp:Label ID="lblMessage" runat="server" CssClass="message" Visible="false"></asp:Label>
            
            <div class="form-group">
                <asp:Label ID="lblProductName" runat="server" Text="Product Name:" AssociatedControlID="txtProductName"></asp:Label>
                <asp:TextBox ID="txtProductName" runat="server" CssClass="form-control" MaxLength="100" required="true"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvProductName" runat="server" ControlToValidate="txtProductName"
                    ErrorMessage="Product name is required" Display="Dynamic" CssClass="validation-error"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <asp:Label ID="lblCategory" runat="server" Text="Category:" AssociatedControlID="ddlCategory"></asp:Label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control" DataSourceID="dsCategories" 
                    DataTextField="CategoryName" DataValueField="CategoryID" required="true">
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvCategory" runat="server" ControlToValidate="ddlCategory"
                    ErrorMessage="Category is required" Display="Dynamic" CssClass="validation-error"></asp:RequiredFieldValidator>
                <asp:SqlDataSource ID="dsCategories" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:SpecsyConnection %>" 
                    SelectCommand="SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryName">
                </asp:SqlDataSource>
            </div>
            
            <div class="form-group">
                <asp:Label ID="lblPrice" runat="server" Text="Price:" AssociatedControlID="txtPrice"></asp:Label>
                <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number" step="0.01" required="true"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtPrice"
                    ErrorMessage="Price is required" Display="Dynamic" CssClass="validation-error"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="cvPrice" runat="server" ControlToValidate="txtPrice"
                    Operator="DataTypeCheck" Type="Currency" ErrorMessage="Invalid price format" 
                    Display="Dynamic" CssClass="validation-error"></asp:CompareValidator>
            </div>
            
            <div class="form-group">
                <asp:Label ID="lblDescription" runat="server" Text="Description:" AssociatedControlID="txtDescription"></asp:Label>
                <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <asp:Label ID="lblStock" runat="server" Text="Stock Quantity:" AssociatedControlID="txtStock"></asp:Label>
                <asp:TextBox ID="txtStock" runat="server" CssClass="form-control" TextMode="Number" required="true"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvStock" runat="server" ControlToValidate="txtStock"
                    ErrorMessage="Stock quantity is required" Display="Dynamic" CssClass="validation-error"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <asp:Label ID="lblImage" runat="server" Text="Product Image:"></asp:Label>
                <asp:FileUpload ID="fuProductImage" runat="server" CssClass="form-control-file" accept=".jpg,.jpeg,.png" />
                <small class="form-text text-muted">Recommended size: 800x800 pixels</small>
                <asp:CustomValidator ID="cvImage" runat="server" 
                    OnServerValidate="ValidateImage" 
                    ErrorMessage="Please upload a valid image file (JPG, PNG)" 
                    Display="Dynamic" CssClass="validation-error"></asp:CustomValidator>
            </div>
            
            <div class="form-group">
                <asp:CheckBox ID="cbIsActive" runat="server" Checked="true" Text=" Product is active" />
            </div>
            
            <div class="form-actions">
                <asp:Button ID="btnSave" runat="server" Text="Save Product" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" CausesValidation="false" OnClick="btnCancel_Click" />
            </div>
        </div>
    </div>
   </div>
</asp:Content>