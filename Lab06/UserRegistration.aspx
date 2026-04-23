<%@ Page Language="VB" CodeFile="UserRegistration.aspx.vb" Inherits="Registration" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Registration - Pine Valley Furniture</title>
    <link href="../assets/theme.css" rel="stylesheet" type="text/css" />
    <style>
        .update-message { display: block; margin: 10px 0; font-weight: 600; padding: 10px; border-radius: 4px; }
        .success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
    </style>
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
            <asp:Label ID="lblCustomerName" runat="server" style="margin-left: 20px; font-weight: 600; color: #fff;"></asp:Label>
            <asp:Label ID="lblCustomerId" runat="server" style="display:none;"></asp:Label>
        </nav>
    </header>
    <div class="container">
        <div class="card" style="max-width: 600px; margin: 0 auto; margin-top: 40px;">
            <h2>Step 1: New Customer Registration</h2>
            <form runat="server">
                <div class="form-group"><label>Full Name</label><asp:TextBox ID="txtName" runat="server"></asp:TextBox></div>
                <div class="form-group"><label>Address</label><asp:TextBox ID="txtAddress" runat="server"></asp:TextBox></div>
                <div class="form-group"><label>City</label><asp:TextBox ID="txtCity" runat="server"></asp:TextBox></div>
                <div style="display:grid; grid-template-columns: 1fr 1fr; gap:20px;">
                    <div class="form-group"><label>State (e.g. NY)</label><asp:TextBox ID="txtState" runat="server" MaxLength="2"></asp:TextBox></div>
                    <div class="form-group"><label>Postal Code</label><asp:TextBox ID="txtPostal" runat="server"></asp:TextBox></div>
                </div>
                <asp:Button ID="btnRegister" runat="server" Text="REGISTER NEW CUSTOMER" CssClass="btn" OnClick="btnRegister_Click" />
                
                <hr style="margin: 40px 0; border: none; border-top: 2px dashed #eee;" />
                
                <h2>Step 2: Update Existing Profile</h2>
                <asp:Label ID="lblUpdateMessage" runat="server" CssClass="update-message" Visible="false"></asp:Label>
                <div class="form-group"><label>Update Name</label><asp:TextBox ID="txtUpdateName" runat="server"></asp:TextBox></div>
                <div class="form-group"><label>Update Address</label><asp:TextBox ID="txtUpdateAddress" runat="server"></asp:TextBox></div>
                <div class="form-group"><label>Update City</label><asp:TextBox ID="txtUpdateCity" runat="server"></asp:TextBox></div>
                <div style="display:grid; grid-template-columns: 1fr 1fr; gap:20px;">
                    <div class="form-group"><label>Update State</label><asp:TextBox ID="txtUpdateState" runat="server" MaxLength="2"></asp:TextBox></div>
                    <div class="form-group"><label>Update Postal</label><asp:TextBox ID="txtUpdatePostal" runat="server"></asp:TextBox></div>
                </div>
                <asp:Button ID="btnUpdate" runat="server" Text="UPDATE MY PROFILE" CssClass="btn secondary-btn" OnClick="btnUpdate_Click" />
            </form>
        </div>
    </div>
</body>
</html>
