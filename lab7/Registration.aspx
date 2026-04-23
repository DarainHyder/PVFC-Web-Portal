<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Registration.aspx.vb" Inherits="RegistrationPage" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Customer Registration - Pine Valley Furniture</title>
    <link href="../assets/theme.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <header>
        <div class="header-brand">
            <img src="../assets/logo.png" alt="Logo" />
            <h1>Pine Valley Furniture</h1>
        </div>
        <nav>
            <a href="Registration.aspx" class="active">Registration</a>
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

            <div class="card" style="max-width: 600px; margin: 0 auto;">
                <h2 style="text-align:left;">New Customer Registration</h2>
                <asp:Label ID="lblMessage" runat="server" CssClass="error-msg" Visible="false" />
                
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-top: 20px;">
                    <div class="form-group">
                        <label>First Name</label>
                        <asp:TextBox ID="txtFirstName" runat="server" />
                        <asp:RequiredFieldValidator ID="rfvFN" runat="server" ControlToValidate="txtFirstName" ErrorMessage="*" ForeColor="Red" Display="Dynamic" />
                    </div>
                    <div class="form-group">
                        <label>Last Name</label>
                        <asp:TextBox ID="txtLastName" runat="server" />
                        <asp:RequiredFieldValidator ID="rfvLN" runat="server" ControlToValidate="txtLastName" ErrorMessage="*" ForeColor="Red" Display="Dynamic" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvAddr" runat="server" ControlToValidate="txtAddress" ErrorMessage="*" ForeColor="Red" Display="Dynamic" />
                </div>

                <div style="display: grid; grid-template-columns: 2fr 1fr 1fr; gap: 20px;">
                    <div class="form-group">
                        <label>City</label>
                        <asp:TextBox ID="txtCity" runat="server" />
                        <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity" ErrorMessage="*" ForeColor="Red" Display="Dynamic" />
                    </div>
                    <div class="form-group">
                        <label>State</label>
                        <asp:TextBox ID="txtState" runat="server" MaxLength="2" />
                        <asp:RegularExpressionValidator ID="revState" runat="server" ControlToValidate="txtState" ValidationExpression="^[A-Z]{2}$" ErrorMessage="(2 letters)" ForeColor="Red" Display="Dynamic" />
                    </div>
                    <div class="form-group">
                        <label>Postal Code</label>
                        <asp:TextBox ID="txtPostalCode" runat="server" />
                    </div>
                </div>

                <div style="margin-top: 30px; display: flex; gap: 15px;">
                    <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn" OnClick="btnRegister_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn secondary-btn" OnClick="btnClear_Click" CausesValidation="false" />
                </div>
            </div>
        </form>
    </div>

    <footer style="text-align:center; margin: 40px 0; color:#666; font-size:0.8rem;">
        &copy; 2026 Internet Application Development | Pine Valley Furniture
    </footer>
</body>
</html>