<%@ Page Language="VB" CodeFile="Catalog.aspx.vb" Inherits="Catalog" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Catalog - Pine Valley Furniture</title>
    <link href="../assets/theme.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <header>
        <div class="header-brand">
            <img src="../assets/logo.png" alt="Logo" />
            <h1>Pine Valley Furniture</h1>
        </div>
        <nav>
            <a href="Products.aspx">Products</a>
            <a href="Catalog.aspx">Catalog</a>
            <a href="Payment.aspx">Payment</a>
            <asp:Label ID="lblCustomerName" runat="server" style="margin-left: 20px; font-weight: 600; color: #fff;"></asp:Label>
            <asp:Label ID="lblCustomerId" runat="server" style="display:none;"></asp:Label>
        </nav>
    </header>
    <div class="container">
        <div class="card">
            <h2>Product Catalog (Admin)</h2>
            <asp:Label ID="lblMessage" runat="server" style="display:block; margin-bottom:15px;"></asp:Label>
            <form runat="server">
                <div style="display:grid; grid-template-columns: 1fr 1fr; gap:20px;">
                    <div class="form-group"><label>Product ID</label><asp:TextBox ID="txtProductId" runat="server"></asp:TextBox></div>
                    <div class="form-group"><label>Standard Price</label><asp:TextBox ID="txtPrice" runat="server"></asp:TextBox></div>
                </div>
                <div class="form-group"><label>Description</label><asp:TextBox ID="txtDescription" runat="server"></asp:TextBox></div>
                <div class="form-group"><label>Finish</label><asp:TextBox ID="txtFinish" runat="server"></asp:TextBox></div>
                <asp:Button ID="btnAddProduct" runat="server" Text="UPDATE CATALOG" CssClass="btn" OnClick="btnUpdateProduct_Click" />
                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn-logout" OnClick="btnLogout_Click" style="display:none;" />
            </form>
        </div>
    </div>
</body>
</html>
