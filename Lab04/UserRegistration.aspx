<%@ Page Language="VB" AutoEventWireup="false" CodeFile="UserRegistration.aspx.vb" Inherits="Registration" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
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
            <a href="UserRegistration.aspx" class="active">Registration</a>
            <a href="Products.aspx">Products</a>
            <a href="Catalog.aspx">Catalog</a>
            <a href="Payment.aspx">Payment</a>
        </nav>
    </header>

    <div class="container">
        <form id="form1" runat="server">
            <div class="card" style="max-width: 600px; margin: 0 auto;">
                <h2>Register New Customer</h2>

                <div class="form-group">
                    <label>Full Name</label>
                    <asp:TextBox ID="txtName" runat="server" placeholder="Full Name" />
                </div>
                <div class="form-group">
                    <label>Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" placeholder="Address" />
                </div>
                <div class="form-group">
                    <label>City</label>
                    <asp:TextBox ID="txtCity" runat="server" placeholder="City" />
                </div>
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:16px;">
                    <div class="form-group">
                        <label>State</label>
                        <asp:TextBox ID="txtState" runat="server" placeholder="e.g. NY" MaxLength="2" />
                    </div>
                    <div class="form-group">
                        <label>Postal Code</label>
                        <asp:TextBox ID="txtPostal" runat="server" placeholder="Postal Code" />
                    </div>
                </div>

                <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn" OnClick="btnRegister_Click" style="width:100%;" />

                <div style="margin-top:16px;">
                    <asp:HyperLink ID="lnkHelpPage" runat="server" NavigateUrl="HelpPage.aspx"
                        style="color:var(--primary-light); text-decoration:none; font-size:0.85rem;"
                        Text="Need Help?" />
                </div>
            </div>

            <%-- Hidden controls for code-behind compatibility --%>
            <asp:Button ID="btnLogout" runat="server" Text="Logout" OnClick="btnLogout_Click" style="display:none;" />
            <asp:Panel ID="pnlCatalog" runat="server" Visible="false"></asp:Panel>
            <asp:HyperLink ID="lnkRegister" runat="server" NavigateUrl="UserRegistration.aspx" style="display:none;" />
            <asp:HyperLink ID="lnkProducts" runat="server" NavigateUrl="Products.aspx" style="display:none;" />
            <asp:HyperLink ID="lnkCatalog" runat="server" NavigateUrl="Catalog.aspx" style="display:none;" />
            <asp:HyperLink ID="lnkPayment" runat="server" NavigateUrl="Payment.aspx" style="display:none;" />
        </form>
    </div>

    <footer style="text-align:center; margin: 40px 0; color:#666; font-size:0.8rem;">
        &copy; 2026 Internet Application Development | Pine Valley Furniture
    </footer>
</body>
</html>
