<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="LoginForm.aspx.cs" Inherits="MWM_webform.Account.LoginForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"> 
    <link href="<%= ResolveUrl("~/css/LoginForm.css?v=2") %>" rel="stylesheet" type="text/css" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="login-container">
        <img src="/Images/logo3.png" />
        <p>Login Form</p>

        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" CssClass="error-message" Visible="false"></asp:Label>

        <div class="input-group">
            <asp:Label ID="lblUsername" runat="server" Text="Username:" CssClass="input-label"></asp:Label>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="input-field" placeholder="Enter Your Username"></asp:TextBox>
        </div>

         <div class="input-group">
            <asp:Label ID="lblPassword" runat="server" Text="Password:" CssClass="input-label"></asp:Label>
            <div class="password-wrapper">
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input-field" ClientIDMode="Static" placeholder="Enter Your Password"></asp:TextBox>
                <span class="toggle-password" onclick="togglePassword()">
                   <i class="fa-solid fa-eye"></i>
                </span>
            </div>
        </div>

        <div class="button-group">
            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-login" OnClick="btnLogin_Click" />
        </div>

        <div class="register-link">
            <span>Don't have an account? </span>
            <a href="/Account/RegisterForm.aspx">Register</a>
        </div>
    </div>

   <script type="text/javascript">
       function togglePassword() {
           var passwordInput = document.getElementById("txtPassword");
           var icon = document.querySelector(".toggle-password i");

           if (passwordInput.type === "password") {
               passwordInput.type = "text";
               icon.classList.replace("fa-eye", "fa-eye-slash");
           } else {
               passwordInput.type = "password";
               icon.classList.replace("fa-eye-slash", "fa-eye");
           }
       }
   </script>

        
</asp:Content>

