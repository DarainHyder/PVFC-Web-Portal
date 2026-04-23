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
            <% If Session("User_Role") = "admin" Then %>
                <a href="Catalog.aspx">Catalog</a>
            <% End If %>
            <a href="UserRegistration.aspx">Registration</a>
            <a href="Payment.aspx">Payment</a>
        </nav>
    </header>

    <div class="container">
        <div class="card" style="max-width: 500px; margin: 0 auto;">
            <h2>Secure Payment</h2>
            <form runat="server">
                <div class="form-group">
                    <label>Order ID</label>
                    <asp:TextBox ID="txtOrderId" runat="server" placeholder="Enter Order ID"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Card Number</label>
                    <asp:TextBox ID="txtCard" runat="server" placeholder="XXXX-XXXX-XXXX-XXXX"></asp:TextBox>
                </div>
                <asp:Button ID="btnProceed" runat="server" Text="CONFIRM PAYMENT" CssClass="btn" OnClick="btnProceed_Click" />
            </form>
        </div>
    </div>
</body>
</html>
