<%@ Page Language="VB" AutoEventWireup="false" %>
    <%@ Import Namespace="System.Data.SqlClient" %>
        <script runat="server">
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ddlCustomer.DataSource = DBHelper.GetDataTable("SELECT CustomerID, CustomerName FROM Customer")
            ddlCustomer.DataTextField = "CustomerName"
            ddlCustomer.DataValueField = "CustomerID"
            ddlCustomer.DataBind()
        End If
    End Sub

    Protected Sub btnReserve_Click(sender As Object, e As EventArgs)
            Try
            Dim resParams As SqlParameter() = {
                New SqlParameter("@CID", ddlCustomer.SelectedValue),
                New SqlParameter("@Date", txtDate.Text),
                New SqlParameter("@People", txtPeople.Text)
            }
            
            Dim query As String = "INSERT INTO Reservation (CustomerID, ReservationDate, NumberOfPeople) VALUES (@CID, @Date, @People)"
            DBHelper.ExecuteNonQuery(query, resParams)

            lblStatus.Text = "Table reserved! Expect an owl confirmation."
            lblStatus.CssClass = "status-msg success"
        Catch ex As Exception
            lblStatus.Text = "Reservation failed: " & ex.Message
            lblStatus.CssClass = "status-msg error"
        End Try
    End Sub
        </script>
        <!DOCTYPE html>
        <html>

        <head runat="server">
            <title>Reservations | Half-Blood Restaurant</title>
            <link rel="stylesheet" href="styles.css" />
        </head>

        <body>
            <div class="container">
                <h2 class="magical-font">Reserve a Table</h2>
                <p>Ensure your place at the banquet.</p>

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
                        <label>Customer</label>
                        <asp:DropDownList ID="ddlCustomer" runat="server"></asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label>Reservation Date</label>
                        <asp:TextBox ID="txtDate" runat="server" TextMode="Date"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Number of People</label>
                        <asp:TextBox ID="txtPeople" runat="server" TextMode="Number" Text="1"></asp:TextBox>
                    </div>

                    <asp:Button ID="btnReserve" runat="server" Text="Reserve Spot" OnClick="btnReserve_Click"
                        CssClass="btn" />
                </form>
            </div>
        </body>

        </html>