<%@ Page Language="VB" CodeFile="Login.aspx.vb" Inherits="Login" %>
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
            <a href="Login.aspx">Login</a>
            <a href="UserRegistration.aspx">Registration</a>
        <asp:Label ID='lblCustomerName' runat='server' style='margin-left: 20px; font-weight: 600; color: #fff;'></asp:Label><asp:Label ID='lblCustomerId' runat='server' style='display:none;'></asp:Label></nav>
    </header>
    <div class="container">
        <form runat="server" class="card" style="max-width: 450px; margin: 0 auto;">
            <h2>Member Login</h2>
            <div class="form-group">
                <label>Username</label>
                <asp:TextBox ID="txtName" runat="server" placeholder="Enter username"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>Password</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter password"></asp:TextBox>
            </div>
            <div class="login-actions">
                <asp:Button ID="btnLogin" runat="server" Text="LOGIN" CssClass="btn" OnClick="btnLogin_Click" />
                <a href="UserRegistration.aspx" class="btn secondary-btn" style="text-decoration:none; display:block; text-align:center;">Register New</a>
            </div>
        </form>
    </div>
</body>
</html>

