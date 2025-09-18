<%@ Page Language="C#" AutoEventWireup="true"  MasterPageFile="~/HeaderFooter.Master" CodeBehind="RegisterForm.aspx.cs" Inherits="MWM_webform.Account.RegisterForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"> 
    <link href="<%= ResolveUrl("~/css/RegisterForm.css?v=2") %>" rel="stylesheet" type="text/css" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server" >
  <center>
    <div class="signup-container">
        <img src="/Images/logo3.png" />
         <p>Sign up now.</p>

         <!-- Username Field with Validation -->
         <div class="form-group">
             <label for="txtUsername">Username:</label>
             <asp:TextBox ID="txtUsername" runat="server" placeholder="Enter username (4-20 characters)" MaxLength="20"></asp:TextBox>
             <asp:RequiredFieldValidator ID="rfvUsername" runat="server" 
                 ControlToValidate="txtUsername" 
                 ErrorMessage="Username is required" 
                 CssClass="validation-error"
                 Display="Dynamic"
                 ValidationGroup="SignupGroup"></asp:RequiredFieldValidator>
             <asp:RegularExpressionValidator ID="revUsername" runat="server"
                 ControlToValidate="txtUsername"
                 ValidationExpression="^[a-zA-Z0-9]{4,20}$"
                 ErrorMessage="4-20 alphanumeric characters only"
                 CssClass="validation-error"
                 Display="Dynamic"
                 ValidationGroup="SignupGroup"></asp:RegularExpressionValidator>
         </div>


         <!-- Password Field with Validation -->
         <div class="form-group">
             <label for="txtPassword">Password:</label>
             <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter password (6-20 characters)" MaxLength="20"></asp:TextBox>
             <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                 ControlToValidate="txtPassword" 
                 ErrorMessage="Password is required" 
                 CssClass="validation-error"
                 Display="Dynamic"
                 ValidationGroup="SignupGroup"></asp:RequiredFieldValidator>
             <asp:RegularExpressionValidator ID="revPassword" runat="server"
                 ControlToValidate="txtPassword"
                 ValidationExpression="^.{6,20}$"
                 ErrorMessage="6-20 characters required"
                 CssClass="validation-error"
                 Display="Dynamic"
                 ValidationGroup="SignupGroup"></asp:RegularExpressionValidator>

         </div>

         <!-- Email Field with Validation -->
         <div class="form-group">
             <label for="txtEmail">Email:</label>
             <asp:TextBox ID="txtEmail" runat="server" placeholder="Enter email" MaxLength="50"></asp:TextBox>
             <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                 ControlToValidate="txtEmail" 
                 ErrorMessage="Email is required" 
                 CssClass="validation-error"
                 Display="Dynamic"
                 ValidationGroup="SignupGroup"></asp:RequiredFieldValidator>
             <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                 ControlToValidate="txtEmail" 
                 ErrorMessage="Invalid email format" 
                 ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                 CssClass="validation-error"
                 Display="Dynamic"
                 ValidationGroup="SignupGroup"></asp:RegularExpressionValidator>
         </div>


         <!-- Full Name Field with Validation -->
         <div class="form-group">
             <label for="txtFullName">Full Name:</label>
             <asp:TextBox ID="txtFullName" runat="server" placeholder="Enter full name (max 50 characters)" MaxLength="50"></asp:TextBox>
             <asp:RequiredFieldValidator ID="rfvFullName" runat="server" 
                 ControlToValidate="txtFullName" 
                 ErrorMessage="Full name is required" 
                 CssClass="validation-error"
                 Display="Dynamic"
                 ValidationGroup="SignupGroup"></asp:RequiredFieldValidator>
             <asp:RegularExpressionValidator ID="revFullName" runat="server"
                 ControlToValidate="txtFullName"
                 ValidationExpression="^[a-zA-Z ]{2,50}$"
                 ErrorMessage="Only letters and spaces (2-50 characters)"
                 CssClass="validation-error"
                 Display="Dynamic"
                 ValidationGroup="SignupGroup"></asp:RegularExpressionValidator>
         </div>


         <!-- Phone Number Field with Validation -->
         <div class="form-group">
             <label for="txtPhoneNumber">Phone Number:</label>
             <asp:TextBox ID="txtPhoneNumber" runat="server" placeholder="Enter 10-digit phone number" MaxLength="10"></asp:TextBox>
             <asp:RequiredFieldValidator ID="rfvPhone" runat="server" 
                 ControlToValidate="txtPhoneNumber" 
                 ErrorMessage="Phone number is required" 
                 CssClass="validation-error"
                 Display="Dynamic"
                 ValidationGroup="SignupGroup"></asp:RequiredFieldValidator>
             <asp:RegularExpressionValidator ID="revPhone" runat="server" 
                 ControlToValidate="txtPhoneNumber" 
                 ErrorMessage="10 digits required" 
                 ValidationExpression="^\d{10}$"
                 CssClass="validation-error"
                 Display="Dynamic"
                 ValidationGroup="SignupGroup"></asp:RegularExpressionValidator>
         </div>

         <asp:Button ID="btnSignup" runat="server" Text="Sign Up" CssClass="btn-signup" OnClick="btnSignup_Click" ValidationGroup="SignupGroup" />
         
         <asp:Label ID="lblMessage" runat="server" CssClass="message" Visible="false"></asp:Label>

         <div class="login-section">
             Already have an account? <a href="LoginForm.aspx">Login here</a>
         </div>

     </div>
 </center>
</asp:Content>