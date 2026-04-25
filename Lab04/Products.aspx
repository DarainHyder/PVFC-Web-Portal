<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Products.aspx.vb" Inherits="Products" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Products - Pine Valley Furniture</title>
    <link href="../assets/theme.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <header>
        <div class="header-brand">
            <img src="../assets/logo.png" alt="Logo" />
            <h1>Pine Valley Furniture</h1>
        </div>
        <nav>
            <a href="UserRegistration.aspx">Registration</a>
            <a href="Products.aspx" class="active">Products</a>
            <a href="Catalog.aspx">Catalog</a>
            <a href="Payment.aspx">Payment</a>
        </nav>
    </header>

    <div class="container">
        <form id="form1" runat="server">
            <div class="card">
                <h2>Products</h2>

                <div style="display: flex; gap: 10px; align-items: flex-end; margin-bottom: 24px;">
                    <div class="form-group" style="flex:1; margin-bottom:0;">
                        <label>Search Products</label>
                        <asp:TextBox ID="txtSearch" runat="server" placeholder="Search for Products" />
                    </div>
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" OnClick="btnSearch_Click" style="height:42px;" />
                    <asp:Button ID="ShowAll" runat="server" Text="Show All" CssClass="btn secondary-btn" OnClick="LoadProducts" style="height:42px;" />
                </div>

                <table class="gv-styled" style="width:100%; border-collapse:collapse;">
                    <thead>
                        <tr>
                            <th style="padding:12px 16px; text-align:left;">#</th>
                            <th style="padding:12px 16px; text-align:left;">Product Description</th>
                            <th style="padding:12px 16px; text-align:left;">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptProdcuts" runat="server" OnItemCommand="rptProdcuts_ItemCommand">
                            <ItemTemplate>
                                <tr>
                                    <td style="padding:12px 16px;"><%# Eval("Product_Id") %></td>
                                    <td style="padding:12px 16px;"><%# Eval("Product_Description") %></td>
                                    <td style="padding:12px 16px;">
                                        <asp:Button ID="btnOrder" runat="server" Text="Order Now" CssClass="btn"
                                            style="padding:6px 16px; font-size:0.8rem;"
                                            CommandName="Order" CommandArgument='<%# Eval("Product_Id") %>' />
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>

                <div style="margin-top:20px;">
                    <asp:HyperLink ID="lnkHelpPage" runat="server" NavigateUrl="HelpPage.aspx"
                        CssClass="secondary-btn" style="text-decoration:none; padding:8px 20px; display:inline-block; font-size:0.85rem;"
                        Text="Need Help?" />
                </div>
            </div>

            <%-- Hidden logout kept for code-behind compatibility --%>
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
