<%@ Page Language="VB" AutoEventWireup="false" %>
    <%@ Import Namespace="System.Data.SqlClient" %>
        <script runat="server">
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ddlCustomer.DataSource = DBHelper.GetDataTable("SELECT CustomerID, CustomerName FROM Customer")
            ddlCustomer.DataTextField = "CustomerName"
            ddlCustomer.DataValueField = "CustomerID"
            ddlCustomer.DataBind()

            ddlItem.DataSource = DBHelper.GetDataTable("SELECT ItemID, ItemName FROM MenuItem")
            ddlItem.DataTextField = "ItemName"
            ddlItem.DataValueField = "ItemID"
            ddlItem.DataBind()

            ddlEmployee.DataSource = DBHelper.GetDataTable("SELECT EmployeeID, EmployeeName FROM Employee")
            ddlEmployee.DataTextField = "EmployeeName"
            ddlEmployee.DataValueField = "EmployeeID"
            ddlEmployee.DataBind()
        End If
    End Sub

    Protected Sub btnSubmit_Click(sender As Object, e As EventArgs)
            Try
            Dim feedParams As SqlParameter() = {
                New SqlParameter("@CID", ddlCustomer.SelectedValue),
                New SqlParameter("@EID", ddlEmployee.SelectedValue),
                New SqlParameter("@IID", ddlItem.SelectedValue),
                New SqlParameter("@SRating", ddlStaffRating.SelectedValue),
                New SqlParameter("@IRating", ddlItemRating.SelectedValue),
                New SqlParameter("@Comment", txtComment.Text)
            }
            
            Dim query As String = "INSERT INTO Feedback (CustomerID, EmployeeID, ItemID, StaffRating, ItemRating, Comment) VALUES (@CID, @EID, @IID, @SRating, @IRating, @Comment)"
            DBHelper.ExecuteNonQuery(query, feedParams)

            lblStatus.Text = "Feedback received. The House Elves thank you!"
            lblStatus.CssClass = "status-msg success"
        Catch ex As Exception
            lblStatus.Text = "Feedback failed: " & ex.Message
            lblStatus.CssClass = "status-msg error"
        End Try
    End Sub
        </script>
        <!DOCTYPE html>
        <html>

        <head runat="server">
            <title>Feedback | Half-Blood Restaurant</title>
            <link rel="stylesheet" href="styles.css" />
        </head>

        <body>
            <div class="container">
                <h2 class="magical-font">Customer Feedback</h2>
                <p>Your owl-sent message helps us improve our charms.</p>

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
                        <label>Who are you?</label>
                        <asp:DropDownList ID="ddlCustomer" runat="server"></asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label>Which staff served you?</label>
                        <asp:DropDownList ID="ddlEmployee" runat="server"></asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label>Which item are you rating?</label>
                        <asp:DropDownList ID="ddlItem" runat="server"></asp:DropDownList>
                    </div>

                    <div style="display: flex; gap: 20px;">
                        <div class="form-group" style="flex: 1;">
                            <label>Staff Rating (1-5)</label>
                            <asp:DropDownList ID="ddlStaffRating" runat="server">
                                <asp:ListItem>5</asp:ListItem>
                                <asp:ListItem>4</asp:ListItem>
                                <asp:ListItem>3</asp:ListItem>
                                <asp:ListItem>2</asp:ListItem>
                                <asp:ListItem>1</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="form-group" style="flex: 1;">
                            <label>Item Rating (1-5)</label>
                            <asp:DropDownList ID="ddlItemRating" runat="server">
                                <asp:ListItem>5</asp:ListItem>
                                <asp:ListItem>4</asp:ListItem>
                                <asp:ListItem>3</asp:ListItem>
                                <asp:ListItem>2</asp:ListItem>
                                <asp:ListItem>1</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Comments</label>
                        <asp:TextBox ID="txtComment" runat="server" TextMode="MultiLine" Rows="4"></asp:TextBox>
                    </div>

                    <asp:Button ID="btnSubmit" runat="server" Text="Send Feedback" OnClick="btnSubmit_Click"
                        CssClass="btn" />
                </form>
            </div>
        </body>

        </html>