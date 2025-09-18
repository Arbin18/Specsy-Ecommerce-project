<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="ManageCategories.aspx.cs" Inherits="MWM_webform.Admin_pages.ManageCategories" %>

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
        <h1>Category Management</h1>
        
        <div class="form-group">
            <asp:TextBox ID="txtNewCategory" runat="server" CssClass="form-control" 
                placeholder="New category name"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNewCategory" 
                ErrorMessage="Category name required" CssClass="text-danger" />
            <asp:Button ID="btnAddCategory" runat="server" Text="Add Category" 
                CssClass="btn-primary" OnClick="btnAddCategory_Click" />
        </div>
        
        <asp:GridView ID="gvCategories" runat="server" AutoGenerateColumns="False" 
            DataKeyNames="CategoryID" CssClass="admin-grid"
            OnRowEditing="gvCategories_RowEditing" OnRowUpdating="gvCategories_RowUpdating" 
            OnRowDeleting="gvCategories_RowDeleting" OnRowCancelingEdit="gvCategories_RowCancelingEdit">
            <Columns>
                <asp:BoundField DataField="CategoryID" HeaderText="ID" ReadOnly="true" />
                <asp:TemplateField HeaderText="Category Name">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtCategoryName" runat="server" Text='<%# Bind("CategoryName") %>' 
                            CssClass="form-control" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCategoryName" 
                            ErrorMessage="Required" CssClass="text-danger" />
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblCategoryName" runat="server" Text='<%# Eval("CategoryName") %>' />
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" 
                    ButtonType="Button" ControlStyle-CssClass="btn-sm" />
            </Columns>
        </asp:GridView>
    </div>
  </div>
</asp:Content>


