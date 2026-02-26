<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="WebApplication1.register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Enterprise Portal | Register</title>
    <link href="register.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
</head>
<body>
    <form id="form2" runat="server">
        <div class="login-container">
            <div class="login-card">
                <div class="brand-section">
                    <h2>Register <span>BuyRentGo</span></h2>
                    <p>Create your account to get started.</p>
                </div>

                <div class="form-group">
                    <label>Username</label>
                    <asp:TextBox ID="txtRegUser" runat="server" CssClass="form-control" placeholder="johndoe123"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="txtRegUser" ErrorMessage="Username is required" ForeColor="Red" Display="Dynamic" Font-Size="XX-Small"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <label>Email Address</label>
                    <asp:TextBox ID="txtRegEmail" runat="server" CssClass="form-control" placeholder="name@company.com"></asp:TextBox>
                    <asp:RegularExpressionValidator ID="rev1" runat="server" ControlToValidate="txtRegEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Invalid email format" ForeColor="Red" Display="Dynamic" Font-Size="XX-Small"></asp:RegularExpressionValidator>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <asp:TextBox ID="txtRegPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfv2" runat="server" ControlToValidate="txtRegPass" ErrorMessage="Password is required" ForeColor="Red" Display="Dynamic" Font-Size="XX-Small"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <label>Account Type</label>
                    <div class="radio-group">
                        <asp:RadioButtonList ID="rblRole" runat="server" RepeatDirection="Horizontal" CssClass="custom-radio">
                            <asp:ListItem Value="Buyer" Selected="True">&nbsp;Buyer</asp:ListItem>
                            <asp:ListItem Value="Seller">&nbsp;Seller</asp:ListItem>
                        </asp:RadioButtonList>
                    </div>
                </div>

                <div class="actions">
                    <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn-primary" OnClick="btnRegister_Click" />
                </div>

                <div class="card-footer">
                    <span>Already have an account?</span>
                    <asp:HyperLink ID="lnkLogin" runat="server" NavigateUrl="login.aspx">Sign In</asp:HyperLink>
                </div>
                
                <asp:Label ID="lblRegMsg" runat="server" CssClass="error-msg"></asp:Label>
            </div>
        </div>
    </form>
</body>
</html>