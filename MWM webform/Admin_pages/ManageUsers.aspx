<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="ManageUsers.aspx.cs" Inherits="MWM_webform.Admin_pages.ManageUsers" %>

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
                <li class="active">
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
                <li>
                    <asp:HyperLink NavigateUrl="~/Admin_pages/ManageCategories.aspx" runat="server">
                        <i class="fas fa-tags"></i> Manage Categories
                    </asp:HyperLink>
                </li>
                
            </ul>
        </div>
        <div class="admin-container">

        <h1>User Management</h1>
        
        <div class="search-controls">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" 
                placeholder="Search users..."></asp:TextBox>
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-primary" 
                OnClick="btnSearch_Click" />
        </div>
        
        <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" 
            DataKeyNames="UserID" CssClass="admin-grid"
            OnRowEditing="gvUsers_RowEditing" OnRowUpdating="gvUsers_RowUpdating" 
            OnRowDeleting="gvUsers_RowDeleting" OnRowCancelingEdit="gvUsers_RowCancelingEdit">
            <Columns>
                <asp:BoundField DataField="UserID" HeaderText="ID" ReadOnly="true" />
                <asp:BoundField DataField="Email" HeaderText="Email" ReadOnly="true" />
                <asp:TemplateField HeaderText="Full Name">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtFullName" runat="server" Text='<%# Bind("FullName") %>' 
                            CssClass="form-control" />
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblFullName" runat="server" Text='<%# Eval("FullName") %>' />
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="PhoneNumber">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtPhoneNumber" runat="server" Text='<%# Bind("PhoneNumber") %>' 
                            CssClass="form-control" />
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblPhoneNumber" runat="server" Text='<%# Eval("PhoneNumber") %>' />
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="CreatedAt" HeaderText="Registered date" 
                    DataFormatString="{0:MM/dd/yyyy}" ReadOnly="true" />
                <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" 
                    ButtonType="Button" ControlStyle-CssClass="btn-sm" />
            </Columns>
        </asp:GridView>
    </div>
    </div>
</asp:Content>

