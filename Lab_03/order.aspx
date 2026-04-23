<%@ Page Language="VB" AutoEventWireup="false" %>
    <%@ Import Namespace="System.Data" %>
        <%@ Import Namespace="System.Data.SqlClient" %>
            <script runat="server">
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
                LoadDropDowns()
        End If
    End Sub

    Private Sub LoadDropDowns()
                ddlCustomer.DataSource = DBHelper.GetDataTable("SELECT CustomerID, CustomerName FROM Customer")
                ddlCustomer.DataTextField = "CustomerName"
                ddlCustomer.DataValueField = "CustomerID"
                ddlCustomer.DataBind()

                ddlItem.DataSource = DBHelper.GetDataTable("SELECT ItemID, ItemName + ' (' + CAST(Price AS VARCHAR) + ')' as Display FROM MenuItem")
                ddlItem.DataTextField = "Display"
                ddlItem.DataValueField = "ItemID"
                ddlItem.DataBind()

                ddlMethod.DataSource = DBHelper.GetDataTable("SELECT MethodID, MethodName FROM PaymentMethod")
                ddlMethod.DataTextField = "MethodName"
                ddlMethod.DataValueField = "MethodID"
                ddlMethod.DataBind()
    End Sub

    Protected Sub btnPlaceOrder_Click(sender As Object, e As EventArgs)
                Try
                ' 1. Create Order using stored procedure
            Dim connStr As String = ConfigurationManager.ConnectionStrings("HalfBloodConn").ConnectionString
            Dim newOrderID As Integer = 0
            
            Using conn As New SqlConnection(connStr)
                Using cmd As New SqlCommand("sp_PlaceNewOrder", conn)
                cmd.CommandType = CommandType.StoredProcedure
                cmd.Parameters.AddWithValue("@CustomerID", ddlCustomer.SelectedValue)
                cmd.Parameters.AddWithValue("@MethodID", ddlMethod.SelectedValue)
                    
                    Dim outParam As New SqlParameter("@NewOrderID", SqlDbType.Int)
                outParam.Direction = ParameterDirection.Output
                cmd.Parameters.Add(outParam)

                conn.Open()
                cmd.ExecuteNonQuery()
                newOrderID = CInt(outParam.Value)
                End Using
            End Using

                ' 2. Add Order Item (This will trigger stock update and total update in DB)
            Dim priceQuery As String = "SELECT Price FROM MenuItem WHERE ItemID = " & ddlItem.SelectedValue
            Dim price As Decimal = CDec(DBHelper.ExecuteScalar(priceQuery))
            Dim quantity As Integer = CInt(txtQuantity.Text)
            
            Dim insertItemQuery As String = "INSERT INTO OrderItem (OrderID, ItemID, Quantity, UnitPrice, Subtotal) VALUES (@OID, @IID, @Qty, @Price, @Sub)"
            Dim itemParams As SqlParameter() = {
                    New SqlParameter("@OID", newOrderID),
                    New SqlParameter("@IID", ddlItem.SelectedValue),
                    New SqlParameter("@Qty", quantity),
                    New SqlParameter("@Price", price),
                    New SqlParameter("@Sub", price * quantity)
                }
                DBHelper.ExecuteNonQuery(insertItemQuery, itemParams)

                lblStatus.Text = "Order #" & newOrderID & " placed successfully! Points added to your house."
                lblStatus.CssClass = "status-msg success"
        Catch ex As Exception
                lblStatus.Text = "Order failed: " & ex.Message
                lblStatus.CssClass = "status-msg error"
        End Try
    End Sub
            </script>
            <!DOCTYPE html>
            <html>

            <head runat="server">
                <title>Place Order | Half-Blood Restaurant</title>
                <link rel="stylesheet" href="styles.css" />
            </head>

            <body>
                <div class="container">
                    <h2 class="magical-font">New Order</h2>
                    <p>Your feast is just a spell away.</p>

                    <nav>
                        <a href="index.aspx">Home</a>
                        <a href="registration.aspx">Registration</a>
                        <a href="search.aspx">Search</a>
                        <a href="order.aspx">Order</a>
                        <a href="reservation.aspx">Reservation</a>
                        <a href="feedback.aspx">Feedback</a>
                    </nav>

                    <form id="form1" runat="server">
                        <asp:Label ID="lblStatus" runat="server" CssClass="status-msg" EnableViewState="false">
                        </asp:Label>

                        <div class="form-group">
                            <label>Customer</label>
                            <asp:DropDownList ID="ddlCustomer" runat="server"></asp:DropDownList>
                        </div>

                        <div class="form-group">
                            <label>Menu Item</label>
                            <asp:DropDownList ID="ddlItem" runat="server"></asp:DropDownList>
                        </div>

                        <div class="form-group">
                            <label>Quantity</label>
                            <asp:TextBox ID="txtQuantity" runat="server" TextMode="Number" Text="1"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label>Payment Method</label>
                            <asp:DropDownList ID="ddlMethod" runat="server"></asp:DropDownList>
                        </div>

                        <asp:Button ID="btnPlaceOrder" runat="server" Text="Summon Food" OnClick="btnPlaceOrder_Click"
                            CssClass="btn" />
                    </form>
                </div>
            </body>

            </html>