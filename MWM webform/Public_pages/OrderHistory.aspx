<%@ Page Title="Order History" Language="C#" MasterPageFile="~/HeaderFooter.Master" AutoEventWireup="true" CodeBehind="OrderHistory.aspx.cs" Inherits="MWM_webform.Public_Pages.OrderHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../css/OrderHistory.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="order-history-container">
        <h1>Your Order History</h1>

        <div class="order-filters">
            <asp:DropDownList ID="ddlStatusFilter" runat="server" AutoPostBack="true" 
                OnSelectedIndexChanged="ddlStatusFilter_SelectedIndexChanged" CssClass="status-filter">
                <asp:ListItem Text="All Orders" Value="All" Selected="True"></asp:ListItem>
                <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                <asp:ListItem Text="Shipped" Value="Shipped"></asp:ListItem>
                <asp:ListItem Text="Delivered" Value="Delivered"></asp:ListItem>
                <asp:ListItem Text="Cancelled" Value="Cancelled"></asp:ListItem>
            </asp:DropDownList>

            <div class="date-range">
                <asp:TextBox ID="txtFromDate" runat="server" TextMode="Date" CssClass="date-input"></asp:TextBox>
                <span>to</span>
                <asp:TextBox ID="txtToDate" runat="server" TextMode="Date" CssClass="date-input"></asp:TextBox>
                <asp:Button ID="btnFilter" runat="server" Text="Filter" OnClick="btnFilter_Click" CssClass="filter-btn" OnClientClick="return false;"/>
            </div>
        </div>

        <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="false" CssClass="orders-grid"
            OnRowCommand="gvOrders_RowCommand" EmptyDataText="No orders found" ShowHeaderWhenEmpty="true">
            <Columns>
                <asp:BoundField DataField="OrderID" HeaderText="Order #" ItemStyle-CssClass="order-id" />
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
                        <asp:Button ID="btnView" runat="server" Text="View" CommandName="ViewOrder" 
                            CommandArgument='<%# Eval("OrderID") %>' CssClass="btn-view" />
                        <asp:Button ID="btnReorder" runat="server" Text="Reorder" CommandName="Reorder" 
                            CommandArgument='<%# Eval("OrderID") %>' CssClass="btn-reorder" 
                            Visible='<%# Eval("Status").ToString() != "Cancelled" %>' />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <div class="pagination">
            <asp:Button ID="btnPrevPage" runat="server" Text="Previous" OnClick="btnPrevPage_Click" Enabled="false" />
            <span class="page-info">Page <asp:Literal ID="litCurrentPage" runat="server" /> of <asp:Literal ID="litTotalPages" runat="server" /></span>
            <asp:Button ID="btnNextPage" runat="server" Text="Next" OnClick="btnNextPage_Click" Enabled="false" />
        </div>
    </div>
</asp:Content>
