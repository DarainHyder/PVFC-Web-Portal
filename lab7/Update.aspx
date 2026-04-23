<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Update.aspx.vb" Inherits="UpdatePage" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Update Information - Pine Valley Furniture</title>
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
            <a href="Update.aspx" class="active">Update</a>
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

            <div class="card" style="max-width: 600px; margin: 0 auto;">
                <h2 style="text-align:left;">Update Customer Information</h2>
                <asp:Label ID="lblMessage" runat="server" CssClass="info-msg" Visible="false" />
                
                <div class="form-group" style="background:#f1f5f3; padding: 15px; border-radius: 8px; margin-top: 15px;">
                    <label>Confirm Customer ID</label>
                    <asp:TextBox ID="txtCustomerID" runat="server" placeholder="e.g. 1" style="max-width: 150px;" />
                    <asp:RequiredFieldValidator ID="rfvID" runat="server" ControlToValidate="txtCustomerID" ErrorMessage="ID Required" ForeColor="Red" Display="Dynamic" Font-Size="0.8em" />
                    <p style="font-size:0.75rem; color:#666; margin-top:5px;">This is the ID assigned during your first registration.</p>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-top: 25px;">
                    <div class="form-group">
                        <label>New First Name</label>
                        <asp:TextBox ID="txtFirstName" runat="server" />
                        <asp:RequiredFieldValidator ID="rfvFN" runat="server" ControlToValidate="txtFirstName" ErrorMessage="*" ForeColor="Red" Display="Dynamic" />
                    </div>
                    <div class="form-group">
                        <label>New Last Name</label>
                        <asp:TextBox ID="txtLastName" runat="server" />
                        <asp:RequiredFieldValidator ID="rfvLN" runat="server" ControlToValidate="txtLastName" ErrorMessage="*" ForeColor="Red" Display="Dynamic" />
                    </div>
                </div>

                <div class="form-group">
                    <label>New Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" />
                </div>

                <div style="display: grid; grid-template-columns: 2fr 1fr 1fr; gap: 20px;">
                    <div class="form-group">
                        <label>City</label>
                        <asp:TextBox ID="txtCity" runat="server" />
                    </div>
                    <div class="form-group">
                        <label>State</label>
                        <asp:TextBox ID="txtState" runat="server" MaxLength="2" />
                        <asp:RegularExpressionValidator ID="revState" runat="server" ControlToValidate="txtState" ValidationExpression="^[A-Z]{2}$" ErrorMessage="(2 capitals)" ForeColor="Red" Display="Dynamic" Font-Size="0.75em" />
                    </div>
                    <div class="form-group">
                        <label>Zip Code</label>
                        <asp:TextBox ID="txtPostalCode" runat="server" />
                    </div>
                </div>

                <div style="margin-top: 30px; display: flex; gap: 15px;">
                    <asp:Button ID="btnUpdate" runat="server" Text="Update Records" CssClass="btn" OnClick="btnUpdate_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="Reset Form" CssClass="btn secondary-btn" OnClick="btnClear_Click" CausesValidation="false" />
                </div>
            </div>
        </form>
    </div>

    <footer style="text-align:center; margin: 40px 0; color:#666; font-size:0.8rem;">
        &copy; 2026 Internet Application Development | Pine Valley Furniture Record Management
    </footer>
</body>
</html>

