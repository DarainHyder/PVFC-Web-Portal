<%@ Page Language="VB" AutoEventWireup="true" CodeFile="CustomerSegmentation.aspx.vb" Inherits="CustomerSegmentationPage" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Customer Segmentation - Pine Valley Furniture</title>
    <link href="../assets/theme.css" rel="stylesheet" type="text/css" />
    <style>
        /* segmentation specific overrides */
        .summary-bar { display: flex; justify-content: center; gap: 20px; margin-bottom: 30px; flex-wrap: wrap; }
        .seg-card { background: white; border-top: 4px solid var(--primary); border-radius: 8px; padding: 20px; min-width: 150px; box-shadow: var(--shadow); text-align: center; }
        .seg-card .num { font-size: 2rem; font-weight: 700; color: var(--primary); }
        .seg-card .lbl { font-size: 0.75rem; color: #666; text-transform: uppercase; margin-top: 5px; }
        
        .dashboard-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 25px; margin-bottom: 30px; }
        .seg-box { background: white; border-radius: 12px; box-shadow: var(--shadow); overflow: hidden; border: 1px solid var(--border-color); }
        .seg-header { padding: 12px 20px; color: white; background: var(--primary); font-weight: 600; display: flex; justify-content: space-between; align-items: center; }
        .badge { background: rgba(255,255,255,0.2); padding: 2px 10px; border-radius: 10px; font-size: 0.75rem; }
        .seg-body { padding: 15px; }
        .seg-info { font-size: 0.75rem; color: #888; padding: 8px 20px; font-style: italic; border-top: 1px solid #eee; background: #fafafa; }
        
        .filter-bar { background: #f1f5f3; padding: 20px; border-radius: 12px; margin-bottom: 30px; display: flex; align-items: center; gap: 20px; flex-wrap: wrap; border: 1px solid var(--border-color); }
        .filter-item { display: flex; align-items: center; gap: 10px; }
        .filter-item label { margin-bottom: 0; white-space: nowrap; }
        .filter-item input { width: 80px; }
    </style>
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
            <a href="Order.aspx">Order</a>
            <a href="Catalog.aspx">Catalog</a>
            <a href="CustomerSegmentation.aspx">Segmentation</a>
            <a href="Logout.aspx" style="font-weight:bold;">Logout</a>
        </nav>
    </header>

    <div class="container">
        <form id="form1" runat="server">
            <div style="margin-bottom: 25px;">
                <h2 style="text-align:left; margin-bottom:5px;">Customer Segmentation Dashboard</h2>
                <p style="color: #666; font-size: 0.9rem;">Analyze customer behavior and value segments in real-time.</p>
            </div>

            <div class="filter-bar">
                <div class="filter-item">
                    <label>Premium ($):</label>
                    <asp:TextBox ID="txtPremiumThreshold" runat="server" Text="1000" />
                </div>
                <div class="filter-item">
                    <label>Frequent (Orders):</label>
                    <asp:TextBox ID="txtFreqThreshold" runat="server" Text="5" />
                </div>
                <div class="filter-item">
                    <label>Bulk (Qty):</label>
                    <asp:TextBox ID="txtBulkThreshold" runat="server" Text="5" />
                </div>
                <asp:Button ID="btnRefresh" runat="server" Text="Update Analysis" CssClass="btn" style="width: auto; padding: 8px 25px;" OnClick="btnRefresh_Click" />
            </div>

            <div class="summary-bar">
                <div class="seg-card"><div class="num"><asp:Label ID="lblTotalCustomers" runat="server" Text="0" /></div><div class="lbl">Total</div></div>
                <div class="seg-card" style="border-color:#2196F3;"><div class="num" style="color:#2196F3;"><asp:Label ID="lblFreqCount" runat="server" Text="0" /></div><div class="lbl">Frequent</div></div>
                <div class="seg-card" style="border-color:#FF9800;"><div class="num" style="color:#FF9800;"><asp:Label ID="lblPremCount" runat="server" Text="0" /></div><div class="lbl">Premium</div></div>
                <div class="seg-card" style="border-color:#4CAF50;"><div class="num" style="color:#4CAF50;"><asp:Label ID="lblBulkCount" runat="server" Text="0" /></div><div class="lbl">Bulk Buyers</div></div>
                <div class="seg-card" style="border-color:#E91E63;"><div class="num" style="color:#E91E63;"><asp:Label ID="lblOverlapCount" runat="server" Text="0" /></div><div class="lbl">Multi-Seg</div></div>
                <div class="seg-card" style="border-color:#00BCD4;"><div class="num" style="color:#00BCD4;"><asp:Label ID="lblNewCount" runat="server" Text="0" /></div><div class="lbl">New</div></div>
            </div>

            <div class="dashboard-grid">
                <div class="seg-box">
                    <div class="seg-header" style="background:#2196F3;">Frequent Customers <span class="badge"><asp:Label ID="lblFreqBadge" runat="server" /></span></div>
                    <div class="seg-body">
                        <asp:GridView ID="gvFrequent" runat="server" CssClass="gv-styled" AutoGenerateColumns="false">
                            <Columns>
                                <asp:BoundField DataField="Customer_Name" HeaderText="Customer" />
                                <asp:BoundField DataField="OrderCount" HeaderText="Orders" ItemStyle-HorizontalAlign="Center" />
                                <asp:BoundField DataField="TotalSpend" HeaderText="Spend" DataFormatString="{0:C}" />
                            </Columns>
                        </asp:GridView>
                    </div>
                    <div class="seg-info">Orders > <asp:Label ID="lblFreqRule" runat="server" /> total</div>
                </div>

                <div class="seg-box">
                    <div class="seg-header" style="background:#FF9800;">Premium Customers <span class="badge"><asp:Label ID="lblPremBadge" runat="server" /></span></div>
                    <div class="seg-body">
                        <asp:GridView ID="gvPremium" runat="server" CssClass="gv-styled" AutoGenerateColumns="false">
                            <Columns>
                                <asp:BoundField DataField="Customer_Name" HeaderText="Customer" />
                                <asp:BoundField DataField="TotalSpend" HeaderText="Total Spend" DataFormatString="{0:C}" />
                                <asp:BoundField DataField="OrderCount" HeaderText="Orders" ItemStyle-HorizontalAlign="Center" />
                            </Columns>
                        </asp:GridView>
                    </div>
                    <div class="seg-info">Total spend > $<asp:Label ID="lblPremRule" runat="server" /></div>
                </div>

                <div class="seg-box">
                    <div class="seg-header" style="background:#E91E63;">Multi-Segment <span class="badge"><asp:Label ID="lblOverBadge" runat="server" /></span></div>
                    <div class="seg-body">
                        <asp:GridView ID="gvOverlap" runat="server" CssClass="gv-styled" AutoGenerateColumns="false">
                            <Columns>
                                <asp:BoundField DataField="Customer_Name" HeaderText="Customer" />
                                <asp:BoundField DataField="Segments" HeaderText="Segments" />
                                <asp:BoundField DataField="TotalSpend" HeaderText="Spend" DataFormatString="{0:C}" />
                            </Columns>
                        </asp:GridView>
                    </div>
                    <div class="seg-info">Appears in 2 or more segments</div>
                </div>

                <div class="seg-box">
                    <div class="seg-header" style="background:#4CAF50;">Bulk Buyers <span class="badge"><asp:Label ID="lblBulkBadge" runat="server" /></span></div>
                    <div class="seg-body">
                        <asp:GridView ID="gvBulk" runat="server" CssClass="gv-styled" AutoGenerateColumns="false">
                            <Columns>
                                <asp:BoundField DataField="Customer_Name" HeaderText="Customer" />
                                <asp:BoundField DataField="TotalQty" HeaderText="Qty" />
                                <asp:BoundField DataField="AvgQtyPerLine" HeaderText="Avg" DataFormatString="{0:F1}" />
                            </Columns>
                        </asp:GridView>
                    </div>
                    <div class="seg-info">Avg qty per line > <asp:Label ID="lblBulkRule" runat="server" /></div>
                </div>
            </div>

            <div class="seg-box" style="margin-bottom: 50px;">
                <div class="seg-header" style="background:#00BCD4;">New Registrations - Real Time <span class="badge"><asp:Label ID="lblNewBadge" runat="server" /></span></div>
                <div class="seg-body">
                    <asp:GridView ID="gvNewCustomers" runat="server" CssClass="gv-styled" AutoGenerateColumns="false">
                        <Columns>
                            <asp:BoundField DataField="Customer_Name" HeaderText="Name" />
                            <asp:BoundField DataField="Customer_City" HeaderText="City" />
                            <asp:BoundField DataField="Customer_State" HeaderText="State" />
                            <asp:BoundField DataField="Status" HeaderText="Status" />
                        </Columns>
                    </asp:GridView>
                </div>
                <div class="seg-info">Customers with zero order history</div>
            </div>
        </form>
    </div>

    <footer style="text-align:center; margin-bottom: 40px; color:#666; font-size:0.8rem;">
        &copy; 2026 Internet Application Development | Pine Valley Furniture
    </footer>
</body>
</html>
