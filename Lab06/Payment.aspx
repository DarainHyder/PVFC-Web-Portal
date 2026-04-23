<%@ Page Language="VB" CodeFile="Payment.aspx.vb" Inherits="Payment" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Payment - Pine Valley Furniture</title>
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
            <h2>Secure Payment</h2>
            <form runat="server">
                <div class="form-group">
                    <label>Order ID</label>
                    <asp:TextBox ID="txtOrderId" runat="server" placeholder="Enter Order ID from previous step"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Card Number</label>
                    <asp:TextBox ID="txtCard" runat="server" placeholder="XXXX-XXXX-XXXX-XXXX"></asp:TextBox>
                </div>
                <div style="display:flex; gap:10px;">
                    <div class="form-group" style="flex:1;">
                        <label>Expiry</label>
                        <asp:TextBox ID="txtExpiry" runat="server" placeholder="MM/YY"></asp:TextBox>
                    </div>
                    <div class="form-group" style="flex:1;">
                        <label>CVV</label>
                        <asp:TextBox ID="txtCVV" runat="server" placeholder="123"></asp:TextBox>
                    </div>
                </div>
                <asp:Button ID="btnProceed" runat="server" Text="CONFIRM PAYMENT" CssClass="btn" OnClick="btnProceed_Click" />
            </form>
        </div>
    </div>
</body>
</html>

