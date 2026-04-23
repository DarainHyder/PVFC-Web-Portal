<%@ Page Language="VB" AutoEventWireup="false" %>
    <%@ Import Namespace="System.Data.SqlClient" %>
        <script runat="server">
    Protected Sub btnRegister_Click(sender As Object, e As EventArgs)
            Try
            Dim regParams As SqlParameter() = {
                New SqlParameter("@Name", txtName.Text),
                New SqlParameter("@Type", ddlType.SelectedValue),
                New SqlParameter("@Street", txtStreet.Text),
                New SqlParameter("@City", txtCity.Text),
                New SqlParameter("@PostalCode", txtPostalCode.Text)
            }
            
            Dim query As String = "INSERT INTO Customer (CustomerName, CustomerType, Street, City, PostalCode) VALUES (@Name, @Type, @Street, @City, @PostalCode)"
            DBHelper.ExecuteNonQuery(query, regParams)

            lblStatus.Text = "Customer registered successfully in the Ministry records!"
            lblStatus.CssClass = "status-msg success"

            ' Clear fields
            txtName.Text = ""
            txtStreet.Text = ""
            txtCity.Text = ""
            txtPostalCode.Text = ""
        Catch ex As Exception
            lblStatus.Text = "A dark wizard interfered: " & ex.Message
            lblStatus.CssClass = "status-msg error"
        End Try
    End Sub
        </script>
        <!DOCTYPE html>
        <html>

        <head runat="server">
            <title>Customer Registration | Half-Blood Restaurant</title>
            <link rel="stylesheet" href="styles.css" />
        </head>

        <body>
            <div class="container">
                <h2 class="magical-font">Customer Registration</h2>
                <p>Fill your details to be recognized by our house elves.</p>

                <nav>
                    <a href="index.aspx">Home</a>
                    <a href="registration.aspx">Registration</a>
                    <a href="search.aspx">Search</a>
                    <a href="order.aspx">Order</a>
                    <a href="reservation.aspx">Reservation</a>
                    <a href="feedback.aspx">Feedback</a>
                </nav>

                <form id="form1" runat="server">
                    <asp:Label ID="lblStatus" runat="server" CssClass="status-msg" EnableViewState="false"></asp:Label>

                    <div class="form-group">
                        <label>Full Name</label>
                        <asp:TextBox ID="txtName" runat="server" Required="true"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Customer Type</label>
                        <asp:DropDownList ID="ddlType" runat="server">
                            <asp:ListItem Value="Regular">Regular Wizard</asp:ListItem>
                            <asp:ListItem Value="VIP">Pure-Blood (VIP)</asp:ListItem>
                            <asp:ListItem Value="New">New Student</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label>Street</label>
                        <asp:TextBox ID="txtStreet" runat="server"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>City</label>
                        <asp:TextBox ID="txtCity" runat="server"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Postal Code</label>
                        <asp:TextBox ID="txtPostalCode" runat="server"></asp:TextBox>
                    </div>

                    <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click"
                        CssClass="btn" />
                </form>

                <div style="margin-top: 20px;">
                    <a href="index.aspx" style="color: var(--gold);">Back to Hall</a>
                </div>
            </div>
        </body>

        </html>