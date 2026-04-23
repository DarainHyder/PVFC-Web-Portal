<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Search.aspx.vb" Inherits="SearchPage" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Search - Pine Valley Furniture</title>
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
            <a href="Search.aspx" class="active">Search</a>
            <a href="Order.aspx">Order</a>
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

            <div class="card" style="margin-bottom: 30px;">
                <h2 style="text-align:left;">Search Products & Inventory</h2>
                <asp:Label ID="lblMessage" runat="server" CssClass="info-msg" Visible="false" />
                
                <div style="display: grid; grid-template-columns: 2fr 2fr 1fr; gap: 20px; align-items: flex-end;">
                    <div class="form-group">
                        <label>Description keywords</label>
                        <asp:TextBox ID="txtProductDesc" runat="server" placeholder="Enter keywords..." />
                    </div>
                    <div class="form-group">
                        <label>Product Line</label>
                        <asp:DropDownList ID="ddlProductLine" runat="server">
                            <asp:ListItem Text="-- Any --" Value="" />
                            <asp:ListItem Text="Living Room" Value="1" />
                            <asp:ListItem Text="Dining Room" Value="2" />
                            <asp:ListItem Text="Bedroom" Value="3" />
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" OnClick="btnSearch_Click" />
                    </div>
                </div>

                <div style="margin-top: 25px;">
                    <asp:GridView ID="gvResults" runat="server" AutoGenerateColumns="False" OnRowCommand="gvResults_RowCommand" DataKeyNames="Product_Id" CssClass="gv-styled" Width="100%">
                        <Columns>
                            <asp:BoundField DataField="Product_Description" HeaderText="Description" />
                            <asp:BoundField DataField="ProductLineName" HeaderText="Category" />
                            <asp:BoundField DataField="Product_Finish" HeaderText="Finish" />
                            <asp:BoundField DataField="Standard_Price" HeaderText="Price" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" />
                            <asp:TemplateField HeaderText="Quantity" ItemStyle-Width="80px">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtQty" runat="server" Text="1" Width="50px" type="number" min="1" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField ItemStyle-Width="120px">
                                <ItemTemplate>
                                    <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" CssClass="btn" style="padding: 5px 12px; font-size: 0.8rem;" CommandName="AddToCart" CommandArgument='<%# Container.DataItemIndex %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>

            <asp:Panel id="cartSummary" runat="server" visible="false" CssClass="card" style="border: 2px solid var(--primary); margin-bottom: 30px;">
                <h3 style="color: var(--primary); margin-bottom: 20px;">Shopping Cart Summary</h3>
                <asp:GridView ID="gvCart" runat="server" AutoGenerateColumns="False" CssClass="gv-styled" Width="100%">
                    <Columns>
                        <asp:BoundField DataField="Description" HeaderText="Item" />
                        <asp:BoundField DataField="Quantity" HeaderText="Qty" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" />
                        <asp:BoundField DataField="Subtotal" HeaderText="Subtotal" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" />
                    </Columns>
                </asp:GridView>
                <div style="text-align: right; margin-top: 20px; padding-top: 15px; border-top: 1px solid #eee;">
                    <span style="font-size: 1.1rem; font-weight: 700; color: var(--primary);">Grand Total: <asp:Label ID="lblTotal" runat="server" Text="$0.00" /></span>
                    <br /><br />
                    <asp:Button ID="btnGoToOrder" runat="server" Text="PROCEED TO ORDER" CssClass="btn" style="width: auto; padding: 10px 40px;" OnClick="btnGoToOrder_Click" />
                </div>
            </asp:Panel>

            <div class="card">
                <h2 style="text-align:left;">Customer Order Lookup</h2>
                <div style="display: grid; grid-template-columns: 2fr 1fr 1fr; gap: 20px; align-items: flex-end;">
                    <div class="form-group">
                        <label>Select Customer</label>
                        <asp:DropDownList ID="ddlCustomer" runat="server" />
                    </div>
                    <div class="form-group">
                        <label>OR Order ID</label>
                        <asp:TextBox ID="txtOrderId" runat="server" placeholder="e.g. 1001" />
                    </div>
                    <div class="form-group" style="display: flex; gap: 10px;">
                        <asp:Button ID="btnCustomerSearch" runat="server" Text="Find" CssClass="btn" OnClick="btnCustomerSearch_Click" CausesValidation="false" />
                        <asp:Button ID="btnClearOrderSearch" runat="server" Text="Clear" CssClass="btn secondary-btn" OnClick="btnClearOrderSearch_Click" CausesValidation="false" />
                    </div>
                </div>

                <asp:Panel ID="pnlOrderResults" runat="server" Visible="false" style="margin-top: 30px;">
                    <div style="padding: 15px; background: #f1f5f3; border-radius: 8px; margin-bottom: 20px; font-weight: 600; color: var(--primary);">
                        <asp:Label ID="lblOrderSummary" runat="server" />
                    </div>
                    <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" CssClass="gv-styled" Width="100%">
                        <Columns>
                            <asp:BoundField DataField="Customer_Name" HeaderText="Customer" />
                            <asp:BoundField DataField="Order_Id" HeaderText="Order ID" />
                            <asp:BoundField DataField="Order_Date" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:BoundField DataField="Product_Description" HeaderText="Product" />
                            <asp:BoundField DataField="Ordered_Quantity" HeaderText="Qty" ItemStyle-HorizontalAlign="Center" />
                            <asp:BoundField DataField="Unit_Price" HeaderText="Price" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" />
                            <asp:BoundField DataField="Line_Total" HeaderText="Total" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" />
                        </Columns>
                    </asp:GridView>
                    <div style="text-align: right; margin-top: 20px; font-weight: 700; color: var(--primary); font-size: 1.1rem;">
                        Grand Total: <asp:Label ID="lblOrderGrandTotal" runat="server" />
                    </div>
                </asp:Panel>
            </div>
        </form>
    </div>

    <footer style="text-align:center; margin: 40px 0; color:#666; font-size:0.8rem;">
        &copy; 2026 Internet Application Development | Pine Valley Furniture
    </footer>
</body>
</html>