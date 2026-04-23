<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Catalog.aspx.vb" Inherits="CatalogPage" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Product Catalog - Pine Valley Furniture</title>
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

            <asp:Label ID="lblMessage" runat="server" CssClass="info-msg" />

            <asp:Panel ID="pnlAdminTools" runat="server" Visible="false" CssClass="card" style="margin-bottom: 30px;">
                <h2 style="text-align:left;">Manage Product Catalog</h2>
                
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 40px;">
                    <div>
                        <h3 style="color: var(--primary); margin-bottom: 15px; font-size: 1.1rem;">Add New Product</h3>
                        <div class="form-group">
                            <label>Description</label>
                            <asp:TextBox ID="txtProductName" runat="server" />
                            <asp:RequiredFieldValidator ID="rfvDesc" runat="server" ControlToValidate="txtProductName" ErrorMessage="Required" ForeColor="Red" Font-Size="0.8em" />
                        </div>
                        <div class="form-group">
                            <label>Finish</label>
                            <asp:TextBox ID="txtFinish" runat="server" />
                        </div>
                        <div class="form-group">
                            <label>Product Line</label>
                            <asp:DropDownList ID="ddlProductLine" runat="server">
                                <asp:ListItem Text="Living Room" Value="1" />
                                <asp:ListItem Text="Dining Room" Value="2" />
                                <asp:ListItem Text="Bedroom" Value="3" />
                            </asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label>Price</label>
                            <asp:TextBox ID="txtUnitPrice" runat="server" />
                            <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtUnitPrice" ErrorMessage="*" ForeColor="Red" Display="Dynamic" />
                            <asp:CompareValidator ID="cvPrice" runat="server" ControlToValidate="txtUnitPrice" Operator="DataTypeCheck" Type="Currency" ErrorMessage="Numbers only" ForeColor="Red" Display="Dynamic" Font-Size="0.8em" />
                        </div>
                        <asp:Button ID="btnAdd" runat="server" Text="Add Product" CssClass="btn" OnClick="btnAddProduct_Click" />
                    </div>

                    <div>
                        <h3 style="color: var(--primary); margin-bottom: 15px; font-size: 1.1rem;">Update Existing Product</h3>
                        <asp:Label ID="lblUpdateMessage" runat="server" Font-Bold="true" Visible="false" />
                        <div class="form-group">
                            <label>Product ID</label>
                            <asp:TextBox ID="txtUpdateID" runat="server" />
                            <asp:RequiredFieldValidator ID="rfvUpdateID" runat="server" ControlToValidate="txtUpdateID" ErrorMessage="Required" ForeColor="Red" Display="Dynamic" ValidationGroup="updateGroup" />
                        </div>
                        <div class="form-group">
                            <label>New Description</label>
                            <asp:TextBox ID="txtUpdateDesc" runat="server" />
                        </div>
                        <div class="form-group">
                            <label>New Price</label>
                            <asp:TextBox ID="txtUpdatePrice" runat="server" />
                        </div>
                        <asp:Button ID="btnUpdateProduct" runat="server" Text="Update Product" CssClass="btn secondary-btn" OnClick="btnUpdateProduct_Click" ValidationGroup="updateGroup" />
                    </div>
                </div>
            </asp:Panel>

            <div class="card">
                <h2 style="text-align:left;">Current Catalog</h2>
                <asp:GridView ID="gvCatalog" runat="server" CssClass="gv-styled"></asp:GridView>
            </div>
        </form>
    </div>

    <footer style="text-align:center; margin: 40px 0; color:#666; font-size:0.8rem;">
        &copy; 2026 Internet Application Development | Pine Valley Furniture
    </footer>
</body>
</html>

