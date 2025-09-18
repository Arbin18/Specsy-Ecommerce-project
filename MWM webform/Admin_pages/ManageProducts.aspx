<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" Inherits="MWM_webform.Admin_pages.ManageProducts" %>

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
        <h1>Product Management</h1>
        
        <asp:Button ID="btnAddProduct" runat="server" Text="Add New Product" 
            CssClass="btn-primary" OnClick="btnAddProduct_Click" />
            
        <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="False" 
            DataKeyNames="ProductID" CssClass="admin-grid"
            OnRowEditing="gvProducts_RowEditing" OnRowUpdating="gvProducts_RowUpdating" 
            OnRowDeleting="gvProducts_RowDeleting" OnRowCancelingEdit="gvProducts_RowCancelingEdit">
            <Columns>
                <asp:BoundField DataField="ProductID" HeaderText="ID" ReadOnly="true" />
                <asp:TemplateField HeaderText="Product Name">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtProductName" runat="server" Text='<%# Bind("ProductName") %>' 
                            CssClass="form-control" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtProductName" 
                            ErrorMessage="Required" CssClass="text-danger" />
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblProductName" runat="server" Text='<%# Eval("ProductName") %>' />
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Category">
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlCategories" runat="server" 
                            DataSourceID="dsCategories" DataTextField="CategoryName" 
                            DataValueField="CategoryID" SelectedValue='<%# Bind("CategoryID") %>'
                            CssClass="form-control">
                        </asp:DropDownList>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblCategory" runat="server" 
                            Text='<%# Eval("CategoryName") %>' />
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Price">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtPrice" runat="server" Text='<%# Bind("Price", "{0:F2}") %>' 
                            CssClass="form-control" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPrice" 
                            ErrorMessage="Required" CssClass="text-danger" />
                        <asp:CompareValidator runat="server" ControlToValidate="txtPrice" 
                            Operator="DataTypeCheck" Type="Currency" ErrorMessage="Invalid price" 
                            CssClass="text-danger" />
                    </EditItemTemplate>
                    <ItemTemplate>
                        $<asp:Label ID="lblPrice" runat="server" Text='<%# Eval("Price", "{0:F2}") %>' />
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Stock Quantity">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtStockQuantity" runat="server" 
                            Text='<%# Bind("StockQuantity") %>' CssClass="form-control" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtStockQuantity" 
                            ErrorMessage="Required" CssClass="text-danger" />
                        <asp:CompareValidator runat="server" ControlToValidate="txtStockQuantity" 
                            Operator="DataTypeCheck" Type="Integer" ErrorMessage="Must be a whole number" 
                            CssClass="text-danger" />
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblStockQuantity" runat="server" 
                            Text='<%# Eval("StockQuantity") %>' />
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Image">
                    <EditItemTemplate>
                        <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control" />
                        <asp:HiddenField ID="hfCurrentImage" runat="server" 
                            Value='<%# Eval("ImagePath") %>' />
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Image ID="imgProduct" runat="server" ImageUrl='<%# Eval("ImagePath") %>' 
                            Width="50" AlternateText='<%# Eval("ProductName") %>' />
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" 
                    ButtonType="Button" ControlStyle-CssClass="btn-sm" />
            </Columns>
        </asp:GridView>
        
        <asp:SqlDataSource ID="dsCategories" runat="server" 
            ConnectionString="<%$ ConnectionStrings:SpecsyConnection %>" 
            SelectCommand="SELECT CategoryID, CategoryName FROM Categories">
        </asp:SqlDataSource>
    </div>
    </div>
</asp:Content>
