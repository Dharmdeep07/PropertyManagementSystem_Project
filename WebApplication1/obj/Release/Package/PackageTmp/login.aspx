<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="WebApplication1.login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Enterprise Portal | Login</title>
    <link href="login.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
</head>
<body>
    <form id="form2" runat="server">
        <div class="login-container">
            <div class="login-card">
                <div class="brand-section">
                    <h2><span>BuyRentGo</span></h2>
                    <p>Welcome back! Please enter your details.</p>
                </div>
                
                <div class="form-group">
                    <label>Username</label>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your username"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Login As</label>
                    <div class="radio-group">
                            <asp:RadioButtonList ID="rblLoginRole" runat="server" RepeatDirection="Horizontal" CssClass="custom-radio">
                            <asp:ListItem Value="buyer" Selected="True">&nbsp;Buyer</asp:ListItem>
                            <asp:ListItem Value="seller">&nbsp;Seller</asp:ListItem>
                        </asp:RadioButtonList>
                    </div>
                </div>
                <div class="actions">
                    <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn-primary" OnClick="btnLogin_Click" />
                </div>

                <asp:Label ID="lblMessage" runat="server" CssClass="error-msg" ForeColor="Red"></asp:Label>

                <div class="card-footer">
                    <span>Don't have an account?</span>
                    <asp:HyperLink ID="lnkRegister" runat="server" NavigateUrl="register.aspx">Create an account</asp:HyperLink>
                    </div>
            </div>

        </div>
    </form>
</body>
</html>