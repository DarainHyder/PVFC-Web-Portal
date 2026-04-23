<%@ Page Language="VB" CodeFile="Orders.aspx.vb" Inherits="Order" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Orders - Pine Valley Furniture</title>
    <link href="../assets/theme.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <header>
        <div class="header-brand">
            <img src="../assets/logo.png" alt="Logo" />
            <h1>Pine Valley Furniture</h1>
        </div>
        <nav><a href="Products.aspx">Products</a><a href="Payment.aspx">Payment</a></nav>
    </header>
    <div class="container">
        <form runat="server" class="card" style="max-width: 500px; margin: 0 auto;">
            <h2>New Order</h2>
            <div class="form-group"><label>Customer</label><asp:DropDownList ID="ddlCustomer" runat="server"></asp:DropDownList></div>
            <div class="form-group"><label>Quantity</label><asp:TextBox ID="txtQuantity" runat="server" OnTextChanged="txtQuantity_TextChanged" AutoPostBack="true">1</asp:TextBox></div>
            <div style="text-align:right; margin:15px 0;">Total: $<asp:Label ID="lblTotalPrice" runat="server" Text="0.00"></asp:Label></div>
            <asp:Button ID="btnOrder" runat="server" Text="ORDER" CssClass="btn" OnClick="btnOrder_Click" />
        </form>
    </div>
</body>
</html>
