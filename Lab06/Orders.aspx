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
            <img src="../assets/logo.png" alt="Pine Tree Logo" />
            <h1>Pine Valley Furniture</h1>
        </div>
        <nav>
            <a href="Products.aspx">Products</a>
            <asp:Panel ID="pnlCatalog" runat="server" style="display:inline;">
                <a href="Catalog.aspx">Catalog</a>
            </asp:Panel>
            <a href="UserRegistration.aspx">Registration</a>
            <a href="Payment.aspx">Payment</a>
        <asp:Label ID='lblCustomerName' runat='server' style='margin-left: 20px; font-weight: 600; color: #fff;'></asp:Label><asp:Label ID='lblCustomerId' runat='server' style='display:none;'></asp:Label></nav>
    </header>

    <div class="container">
        <div class="card" style="max-width: 500px; margin: 0 auto;">
            <h2>Place New Order</h2>
            <form runat="server">
                <div class="form-group">
                    <label>Select Customer</label>
                    <asp:DropDownList ID="ddlCustomer" runat="server"></asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>Quantity</label>
                    <asp:TextBox ID="txtQuantity" runat="server" TextMode="Number" OnTextChanged="txtQuantity_TextChanged" AutoPostBack="true">1</asp:TextBox>
                </div>
                <div style="margin-bottom:20px; text-align:right;">
                    <label style="display:inline;">Total Price: $</label>
                    <asp:Label ID="lblTotalPrice" runat="server" Font-Bold="true" Text="0.00"></asp:Label>
                </div>
                <asp:Button ID="btnOrder" runat="server" Text="PLACE ORDER" CssClass="btn" OnClick="btnOrder_Click" />
            </form>
        </div>
    </div>
</body>
</html>

