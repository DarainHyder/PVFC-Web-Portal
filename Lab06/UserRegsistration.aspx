<%@ Page Language="VB" AutoEventWireup="false" CodeFile="UserRegsistration.aspx.vb" Inherits="UserRegsistration" %>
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
            <a href="UserRegsistration.aspx" class="active">Registration</a>
            <a href="Products.aspx">Products</a>
            <a href="Catalog.aspx">Catalog</a>
            <a href="Payment.aspx">Payment</a>
            <asp:Label ID="lblCustomerName" runat="server" style="margin-left:auto; font-weight:600; color:#fff;"></asp:Label>
        </nav>
    </header>
    <div class="container">
        <form id="form1" runat="server">
            <div class="card" style="max-width:680px; margin:0 auto;">
                <h2>New Customer Registration</h2>
                <div class="form-group"><label>Full Name</label><asp:TextBox ID="txtName" runat="server" placeholder="Full Name" /></div>
                <div class="form-group"><label>Address</label><asp:TextBox ID="txtAddress" runat="server" placeholder="Address" /></div>
                <div class="form-group"><label>City</label><asp:TextBox ID="txtCity" runat="server" placeholder="City" /></div>
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:20px;">
                    <div class="form-group"><label>State</label><asp:TextBox ID="txtState" runat="server" placeholder="e.g. NY" MaxLength="2" /></div>
                    <div class="form-group"><label>Postal Code</label><asp:TextBox ID="txtPostal" runat="server" placeholder="Postal Code" /></div>
                </div>
                <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn" OnClick="btnRegister_Click" style="width:100%;" />
                <asp:Label ID="lblRegisterMsg" runat="server" style="display:block; margin-top:10px; font-weight:600;" />
                <hr style="margin: 40px 0; border: none; border-top: 2px dashed #e0e0e0;" />
                <h2>Update Your Information</h2>
                <asp:Panel ID="pnlAdminCustomerId" runat="server" Visible="false">
                    <div class="form-group"><label>Customer ID to Update</label><asp:TextBox ID="txtUpdateCustomerId" runat="server" placeholder="Customer ID to update" /></div>
                </asp:Panel>
                <div class="form-group"><label>Full Name</label><asp:TextBox ID="txtUpdName" runat="server" placeholder="Full Name" /></div>
                <div class="form-group"><label>Address</label><asp:TextBox ID="txtUpdAddress" runat="server" placeholder="Address" /></div>
                <div class="form-group"><label>City</label><asp:TextBox ID="txtUpdCity" runat="server" placeholder="City" /></div>
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:20px;">
                    <div class="form-group"><label>State</label><asp:TextBox ID="txtUpdState" runat="server" placeholder="e.g. NY" MaxLength="2" /></div>
                    <div class="form-group"><label>Postal Code</label><asp:TextBox ID="txtUpdPostal" runat="server" placeholder="Postal Code" /></div>
                </div>
                <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn secondary-btn" OnClick="btnUpdate_Click" style="width:100%;" />
                <asp:Label ID="lblUpdateMsg" runat="server" style="display:block; margin-top:10px; font-weight:600;" />
                <div style="margin-top:20px;"><asp:HyperLink ID="lnkHelpPage" runat="server" NavigateUrl="HelpPage.aspx" style="color:var(--primary-light); text-decoration:none; font-size:0.85rem;" Text="Need Help?" /></div>
            </div>
            <asp:Button ID="btnLogout" runat="server" Text="Logout" OnClick="btnLogout_Click" style="display:none;" />
            <asp:Panel ID="pnlCatalog" runat="server" Visible="false"></asp:Panel>
            <asp:HyperLink ID="lnkRegister" runat="server" NavigateUrl="UserRegsistration.aspx" style="display:none;" />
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