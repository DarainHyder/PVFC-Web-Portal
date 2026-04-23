<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Login.aspx.vb" Inherits="LoginPage" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login - Pine Valley Furniture</title>
    <link href="../assets/theme.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <header>
        <div class="header-brand">
            <img src="../assets/logo.png" alt="Logo" />
            <h1>Pine Valley Furniture</h1>
        </div>
        <nav>
            <a href="index.html">Dashboard</a>
            <a href="Signup.aspx">Sign Up</a>
        </nav>
    </header>
    <div class="container">
        <form id="form1" runat="server" class="card" style="max-width: 450px; margin: 0 auto;">
            <h2>Member Login</h2>
            <asp:Label ID="lblError" runat="server" CssClass="error-msg" Visible="false" />
            
            <div class="form-group">
                <label>Username</label>
                <asp:TextBox ID="txtUser" runat="server" placeholder="Enter username"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <label>Password</label>
                <asp:TextBox ID="txtPass" runat="server" TextMode="Password" placeholder="Enter password"></asp:TextBox>
            </div>
            
            <div class="login-actions">
                <asp:Button ID="btnLogin" runat="server" Text="LOGIN" CssClass="btn" OnClick="btnLogin_Click" />
                <p style="text-align:center; margin-top:20px; font-size:0.9rem;">
                    New customer? <a href="Signup.aspx" style="color: var(--primary); font-weight:600;">Sign Up here</a>
                </p>
            </div>
            
            <div style="margin-top:20px; padding-top:20px; border-top:1px solid #eee; font-size:0.8rem; color:#666;">
                <strong>Demo Credentials:</strong><br />
                admin: 123 (Full Access)<br />
                user: 123 (Limited Access)
            </div>
        </form>
    </div>
</body>
</html>