<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="WebApplication1.admin.login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Login | BuyRentGo</title>
    <link href="../login.css" rel="stylesheet" /> </head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <div class="login-card">
                <div class="brand-section">
                    <h2>Admin <span>Portal</span></h2>
                    <p>Enter administrative credentials to proceed.</p>
                </div>
                <div class="form-group">
                    <label>Admin Username</label>
                    <asp:TextBox ID="txtAdminName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                </div>
                <asp:Button ID="btnLogin" runat="server" Text="Access Dashboard" CssClass="btn-primary" OnClick="btnLogin_Click" />
                <asp:Label ID="lblMsg" runat="server" ForeColor="Red" CssClass="error-msg"></asp:Label>
            </div>
        </div>
    </form>
</body>
</html>