<%@ Page Title="Add Category" Language="C#" MasterPageFile="~/HeaderFooter.Master" AutoEventWireup="true" CodeBehind="AddCategory.aspx.cs" Inherits="MWM_webform.Admin_pages.AddCategory" %>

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
                <li class="active">
                    <asp:HyperLink NavigateUrl="~/Admin_pages/ManageCategories.aspx" runat="server">
                        <i class="fas fa-tags"></i> Manage Categories
                    </asp:HyperLink>
                </li>
            </ul>
        </div>

        <div class="admin-container">
        <h1><i class="fas fa-tag"></i> Add New Category</h1>
        
        <div class="admin-form">
            <asp:Label ID="lblMessage" runat="server" CssClass="message" Visible="false"></asp:Label>
            
            <div class="form-group">
                <asp:Label ID="lblCategoryName" runat="server" Text="Category Name:" AssociatedControlID="txtCategoryName"></asp:Label>
                <asp:TextBox ID="txtCategoryName" runat="server" CssClass="form-control" MaxLength="50" required="true"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvCategoryName" runat="server" ControlToValidate="txtCategoryName"
                    ErrorMessage="Category name is required" Display="Dynamic" CssClass="validation-error"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <asp:Label ID="lblDescription" runat="server" Text="Description:" AssociatedControlID="txtDescription"></asp:Label>
                <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <asp:Label ID="lblParentCategory" runat="server" Text="Parent Category (Optional):"></asp:Label>
                <asp:DropDownList ID="ddlParentCategory" runat="server" CssClass="form-control" 
                    DataSourceID="dsParentCategories" DataTextField="CategoryName" 
                    DataValueField="CategoryID" AppendDataBoundItems="true">
                    <asp:ListItem Value="" Text="-- No Parent Category --"></asp:ListItem>
                </asp:DropDownList>
                <asp:SqlDataSource ID="dsParentCategories" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:SpecsyConnection %>" 
                    SelectCommand="SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryName">
                </asp:SqlDataSource>
            </div>
            
            <div class="form-group">
                <asp:Label ID="lblCategoryImage" runat="server" Text="Category Image (Optional):"></asp:Label>
                <asp:FileUpload ID="fuCategoryImage" runat="server" CssClass="form-control-file" accept=".jpg,.jpeg,.png" />
                <small class="form-text text-muted">Recommended size: 500x500 pixels</small>
                <asp:CustomValidator ID="cvImage" runat="server" 
                    OnServerValidate="ValidateImage" 
                    ErrorMessage="Please upload a valid image file (JPG, PNG)" 
                    Display="Dynamic" CssClass="validation-error"></asp:CustomValidator>
            </div>
            
            <div class="form-actions">
                <asp:Button ID="btnSave" runat="server" Text="Save Category" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" CausesValidation="false" OnClick="btnCancel_Click" />
            </div>
        </div>
    </div>
   </div>
</asp:Content>
