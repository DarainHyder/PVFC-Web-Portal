<%@ Page Language="VB" CodeFile="UserRegistration.aspx.vb" Inherits="Registration" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Registration - Pine Valley Furniture</title>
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
        </nav>
    </header>
    <div class="container">
        <div class="card" style="max-width: 600px; margin: 0 auto;">
            <h2>Customer Registration</h2>
            <form runat="server">
                <div class="form-group"><label>Full Name</label><asp:TextBox ID="txtName" runat="server" placeholder="Enter Name"></asp:TextBox></div>
                <div class="form-group"><label>Address</label><asp:TextBox ID="txtAddress" runat="server" placeholder="Enter Address"></asp:TextBox></div>
                <div class="form-group"><label>City</label><asp:TextBox ID="txtCity" runat="server" placeholder="Enter City"></asp:TextBox></div>
                <div class="form-group"><label>State</label><asp:TextBox ID="txtState" runat="server" placeholder="State"></asp:TextBox></div>
                <div class="form-group"><label>Postal Code</label><asp:TextBox ID="txtPostal" runat="server" placeholder="Zip"></asp:TextBox></div>
                <asp:Button ID="btnRegister" runat="server" Text="REGISTER" CssClass="btn" OnClick="btnRegister_Click" />
            </form>
        </div>
    </div>
</body>
</html>
