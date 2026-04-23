<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Help.aspx.vb" Inherits="HelpPage" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Help & Support - Pine Valley Furniture</title>
    <link href="../assets/theme.css" rel="stylesheet" type="text/css" />
    <style>
        .help-item { margin-bottom: 25px; padding-bottom: 20px; border-bottom: 1px solid #f0f0f0; }
        .help-item:last-child { border-bottom: none; }
        .help-item h4 { color: var(--primary); margin-bottom: 10px; font-size: 1.1rem; }
        .help-item p { color: #555; line-height: 1.6; }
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
            <div style="margin-bottom: 20px;">
                <a href="index.html" class="secondary-btn" style="text-decoration:none; padding: 5px 15px; font-size: 0.8rem; border-radius: 4px;">&larr; Dashboard</a>
                <span style="margin-left: 20px; font-weight: 600; color: var(--primary);"><asp:Label ID="lblWelcome" runat="server" /></span>
            </div>

            <div class="card">
                <h2 style="text-align:left; margin-bottom:10px;">Help & Support Center</h2>
                <p style="color: #666; font-size: 0.9rem; margin-bottom: 30px;">How to use the PVFC Digital Environment.</p>

                <div class="help-item">
                    <h4>Member Registration</h4>
                    <p>New customers can join the PVFC network via the <strong>Registration</strong> page. After signing up, you will be assigned a unique Customer ID which is required for placing orders and updating your records.</p>
                </div>

                <div class="help-item">
                    <h4>Product Search & Cart</h4>
                    <p>Navigate to <strong>Search</strong> to browse our inventory. You can filter by product category or keywords. Add items to your temporary shopping cart with your desired quantities before proceeding to checkout.</p>
                </div>

                <div class="help-item">
                    <h4>Customer Segmentation</h4>
                    <p>The <strong>Segmentation Dashboard</strong> is a powerful tool for authorized staff to analyze buyer patterns. It automatically categorizes customers into Premium, Frequent, and Bulk Buyer segments based on live transaction data.</p>
                </div>

                <div class="help-item">
                    <h4>Inventory Management</h4>
                    <p>The <strong>Catalog</strong> page allows admins to add new products or update existing pricing and descriptions. Changes made here reflect immediately across the entire platform.</p>
                </div>

                <div class="help-item" style="background:#f1f5f3; padding: 20px; border-radius: 8px; border-bottom:none;">
                    <h4 style="margin-top:0;">Database Access</h4>
                    <p>This lab environment is connected to a remote MSSQL database hosted on somee.com. Ensure you have an active internet connection for real-time data retrieval and updates.</p>
                </div>
            </div>
        </form>
    </div>

    <footer style="text-align:center; margin: 40px 0; color:#666; font-size:0.8rem;">
        &copy; 2026 Internet Application Development | Pine Valley Furniture Support
    </footer>
</body>
</html>