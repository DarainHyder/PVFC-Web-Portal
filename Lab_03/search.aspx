<%@ Page Language="VB" AutoEventWireup="false" %>
    <%@ Import Namespace="System.Data" %>
        <%@ Import Namespace="System.Data.SqlClient" %>
            <script runat="server">
    Protected Sub btnSearch_Click(sender As Object, e As EventArgs)
                Try
            Dim query As String = ""
            If ddlSearchType.SelectedValue = "Menu" Then
                query = "SELECT ItemName as Name, Price, Category FROM MenuItem WHERE ItemName LIKE '%' + @Query + '%'"
                Else
                query = "SELECT CustomerName as Name, CustomerType, City FROM Customer WHERE CustomerName LIKE '%' + @Query + '%'"
            End If
            
            Dim params As SqlParameter() = { New SqlParameter("@Query", txtSearch.Text) }
            Dim dt As DataTable = DBHelper.GetDataTable(query) ' Note: Adjusted DBHelper to handle params in a real scenario, but for simplicity here I'll use a string concat or update DBHelper

                ' Re-implementing with params for safety
            Using conn As New SqlConnection(ConfigurationManager.ConnectionStrings("HalfBloodConn").ConnectionString)
                Using cmd As New SqlCommand(query, conn)
                cmd.Parameters.AddRange(params)
                    Dim adapter As New SqlDataAdapter(cmd)
                    Dim resultDt As New DataTable()
                adapter.Fill(resultDt)
                gvResults.DataSource = resultDt
                gvResults.DataBind()
                End Using
            End Using
            
            If gvResults.Rows.Count = 0 Then
                lblStatus.Text = "No magical matches found."
                lblStatus.CssClass = "status-msg error"
                Else
                lblStatus.Text = "Apparated " & gvResults.Rows.Count & " results."
                lblStatus.CssClass = "status-msg success"
            End If
        Catch ex As Exception
                lblStatus.Text = "Confusion charm detected: " & ex.Message
                lblStatus.CssClass = "status-msg error"
        End Try
    End Sub
            </script>
            <!DOCTYPE html>
            <html>

            <head runat="server">
                <title>Magical Search | Half-Blood Restaurant</title>
                <link rel="stylesheet" href="styles.css" />
                <style>
                    .gridview {
                        width: 100%;
                        border-collapse: collapse;
                        margin-top: 20px;
                        color: var(--parchment);
                    }

                    .gridview th {
                        border-bottom: 2px solid var(--gold);
                        padding: 10px;
                        text-align: left;
                        color: var(--gold);
                    }

                    .gridview td {
                        padding: 10px;
                        border-bottom: 1px solid rgba(212, 175, 55, 0.2);
                    }
                </style>
            </head>

            <body>
                <div class="container">
                    <h2 class="magical-font">Magical Search</h2>
                    <p>Reveal what is hidden in our scrolls.</p>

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

                        <div class="form-group" style="display: flex; gap: 10px;">
                            <asp:DropDownList ID="ddlSearchType" runat="server" Width="150px">
                                <asp:ListItem Value="Menu">Menu Items</asp:ListItem>
                                <asp:ListItem Value="Customer">Customers</asp:ListItem>
                            </asp:DropDownList>
                            <asp:TextBox ID="txtSearch" runat="server" placeholder="Enter partial name...">
                            </asp:TextBox>
                            <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click"
                                CssClass="btn" />
                        </div>

                        <asp:GridView ID="gvResults" runat="server" CssClass="gridview" AutoGenerateColumns="true">
                        </asp:GridView>
                    </form>
                </div>
            </body>

            </html>