<%@ Page Language="VB" CodeFile="HelpPage.aspx.vb" Inherits="HelpPage" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Help - Pine Valley Furniture</title>
    <link href="../assets/theme.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <header>
        <div class="header-brand"><img src="../assets/logo.png" alt="Logo" /><h1>Pine Valley Furniture</h1></div>
        <nav><a href="Products.aspx">Back to Shop</a><asp:Label ID='lblCustomerName' runat='server' style='margin-left: 20px; font-weight: 600; color: #fff;'></asp:Label><asp:Label ID='lblCustomerId' runat='server' style='display:none;'></asp:Label></nav>
    </header>
    <div class="container">
        <div class="card">
            <h2>Customer Support</h2>
            <p>If you have any issues with your order, please contact our support team.</p>
            <div style="margin-top:20px;">
                <label>FAQ</label>
                <p>1. How to place an order? Go to Products and click Order.</p>
                <p>2. How to pay? Use the Payment page with your Order ID.</p>
            </div>
        </div>
    </div>
</body>
</html>

