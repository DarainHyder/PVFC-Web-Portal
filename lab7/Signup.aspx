<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Signup.aspx.vb" Inherits="SignupPage" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Sign Up - Pine Valley Furniture</title>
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
            <a href="index.html">Dashboard</a>
        </nav>
    </header>

    <div class="container">
        <form id="form1" runat="server">
            <div class="card" style="max-width: 600px; margin: 0 auto;">
                <h2 style="text-align:left;">Create New Account</h2>
                <asp:Label ID="lblMessage" runat="server" CssClass="info-msg" Visible="false" />
                
                <h3 style="color: var(--primary); font-size: 1.1rem; border-bottom: 1px solid #eee; padding-bottom: 10px; margin-top: 25px; margin-bottom: 20px;">1. Login Credentials</h3>
                <div class="form-group">
                    <label>Username</label>
                    <asp:TextBox ID="txtUsername" runat="server" placeholder="Choose a username" />
                    <asp:RequiredFieldValidator ID="rfvUser" runat="server" ControlToValidate="txtUsername" ErrorMessage="Username required" ForeColor="Red" Display="Dynamic" Font-Size="0.8em" />
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Strong password" />
                    <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password required" ForeColor="Red" Display="Dynamic" Font-Size="0.8em" />
                </div>

                <h3 style="color: var(--primary); font-size: 1.1rem; border-bottom: 1px solid #eee; padding-bottom: 10px; margin-top: 30px; margin-bottom: 20px;">2. Personal Information</h3>
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div class="form-group">
                        <label>First Name</label>
                        <asp:TextBox ID="txtFirstName" runat="server" />
                    </div>
                    <div class="form-group">
                        <label>Last Name</label>
                        <asp:TextBox ID="txtLastName" runat="server" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Full Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" placeholder="Street, Apartment, suite" />
                </div>

                <div style="display: grid; grid-template-columns: 2fr 1fr 1fr; gap: 20px;">
                    <div class="form-group">
                        <label>City</label>
                        <asp:TextBox ID="txtCity" runat="server" />
                    </div>
                    <div class="form-group">
                        <label>State (2 letters)</label>
                        <asp:TextBox ID="txtState" runat="server" MaxLength="2" />
                    </div>
                    <div class="form-group">
                        <label>Zip Code</label>
                        <asp:TextBox ID="txtPostalCode" runat="server" />
                    </div>
                </div>

                <div style="margin-top: 30px;">
                    <asp:Button ID="btnSignup" runat="server" Text="CREATE ACCOUNT" CssClass="btn" OnClick="btnSignup_Click" />
                    <p style="text-align:center; margin-top:20px; font-size:0.9rem; color:#666;">
                        Already have an account? <a href="Login.aspx" style="color: var(--primary); font-weight:600;">Login here</a>
                    </p>
                </div>
            </div>
        </form>
    </div>

    <footer style="text-align:center; margin: 40px 0; color:#666; font-size:0.8rem;">
        &copy; 2026 Internet Application Development | Pine Valley Furniture
    </footer>
</body>
</html>


