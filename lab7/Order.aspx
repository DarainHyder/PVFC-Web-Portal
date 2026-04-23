<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Order.aspx.vb" Inherits="OrderPage" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Order Placement - Pine Valley Furniture</title>
    <link href="../assets/theme.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <header>
        <div class="header-brand">
            <img src="../assets/logo.png" alt="Logo" />
            <h1>Pine Valley Furniture</h1>
        </div>
        <nav>
            <a href="Registration.aspx">Registration</a>
            <a href="Update.aspx">Update</a>
            <a href="Search.aspx">Search</a>
            <a href="Order.aspx" class="active">Order</a>
            <a href="Catalog.aspx">Catalog</a>
            <a href="CustomerSegmentation.aspx">Segmentation</a>
            <a href="Logout.aspx" style="font-weight:bold;">Logout</a>
        </nav>
    </header>

    <div class="container">
        <form id="form1" runat="server">
            <div style="margin-bottom: 20px;">
                <a href="index.html" class="secondary-btn" style="text-decoration:none; padding: 5px 15px; font-size: 0.8rem; border-radius: 4px;">&larr; Dashboard</a>
                <span style="margin-left: 20px; font-weight: 600; color: var(--primary);"><asp:Label ID="lblWelcome" runat="server" /></span>
            </div>

            <div class="card">
                <h2 style="text-align:left;">Order Placement</h2>
                <asp:Label ID="lblMessage" runat="server" CssClass="info-msg" />
                
                <div style="margin: 20px 0; padding: 15px; background: #f1f5f3; border-radius: 8px; border-left: 4px solid var(--primary);">
                    <asp:Label ID="lblCustomerInfo" runat="server" Font-Bold="true" style="color: var(--primary);" />
                </div>

                <div class="form-group" style="max-width: 300px;">
                    <label>Order Date</label>
                    <asp:TextBox ID="txtOrderDate" runat="server" placeholder="YYYY-MM-DD" />
                </div>

                <h3 style="color: var(--primary); font-size: 1.1rem; margin-top: 30px; margin-bottom: 15px;">Current Cart Items</h3>
                <asp:GridView ID="gvCart" runat="server" AutoGenerateColumns="False" CssClass="gv-styled" Width="100%">
                    <Columns>
                        <asp:BoundField DataField="Description" HeaderText="Item" />
                        <asp:BoundField DataField="Quantity" HeaderText="Qty" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" />
                        <asp:BoundField DataField="Subtotal" HeaderText="Subtotal" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" />
                    </Columns>
                </asp:GridView>

                <div style="text-align: right; margin-top: 20px; padding: 15px; border-top: 2px solid var(--primary);">
                    <span style="font-size: 1.2rem; font-weight: 700; color: var(--primary);">Total Amount: <asp:Label ID="lblGrandTotal" runat="server" Text="$0.00" /></span>
                </div>

                <div style="margin-top: 30px; display: flex; gap: 15px;">
                    <asp:Button ID="btnPlaceOrder" runat="server" Text="Place Order" CssClass="btn" OnClick="btnPlaceOrder_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="Clear Cart" CssClass="btn secondary-btn" OnClick="btnClear_Click" CausesValidation="false" />
                </div>
            </div>
        </form>
    </div>

    <footer style="text-align:center; margin: 40px 0; color:#666; font-size:0.8rem;">
        &copy; 2026 Internet Application Development | Pine Valley Furniture
    </footer>
</body>
</html>