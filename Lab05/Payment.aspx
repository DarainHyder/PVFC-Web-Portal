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
            <img src="../assets/logo.png" alt="Logo" />
            <h1>Pine Valley Furniture</h1>
        </div>
        <nav><a href="Products.aspx">Products</a><a href="UserRegistration.aspx">Registration</a></nav>
    </header>
    <div class="container">
        <form runat="server" class="card" style="max-width: 500px; margin: 0 auto;">
            <h2>Payment</h2>
            <div class="form-group"><label>Order ID</label><asp:TextBox ID="txtOrderId" runat="server"></asp:TextBox></div>
            <asp:Button runat="server" Text="CONFIRM PAYMENT" CssClass="btn" OnClick="btnProceed_Click" />
        </form>
    </div>
</body>
</html>
