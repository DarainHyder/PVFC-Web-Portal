Imports System
Imports System.Configuration
Imports System.Data.SqlClient
Imports System.Diagnostics


Partial Class Products
    Inherits System.Web.UI.Page

    Dim connString As String = ConfigurationManager.ConnectionStrings("PVFC").ConnectionString

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) 
        ' Visibility is handled in the .aspx markup
        If Not IsPostBack Then
            LoadProducts(Nothing, Nothing)
        End If
    End Sub

    ' Added signature (sender, e) so it can be called from OnClick in .aspx
    Protected Sub LoadProducts(ByVal sender As Object, ByVal e As EventArgs)
        Dim conn As New SqlConnection(connString)
        Try
            Dim cmd As New SqlCommand
            cmd.Connection = conn
            cmd.CommandText = "SELECT Product_Id, Product_Description FROM PRODUCT_t"
            conn.Open()
            Dim reader As SqlDataReader = cmd.ExecuteReader()
            rptProdcuts.DataSource = reader
            rptProdcuts.DataBind()
        Catch ex As Exception
            Debug.WriteLine("Database Error: " & ex.Message)
        Finally
            conn.Close()
        End Try
    End Sub

    Protected Sub btnSearch_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim conn As New SqlConnection(connString)
        Try
            Dim cmd As New SqlCommand
            cmd.Connection = conn
            cmd.CommandText = "SELECT Product_Id, Product_Description FROM PRODUCT_t WHERE Product_Description LIKE '%" & txtSearch.Text.Replace("'", "''") & "%'"
            conn.Open()
            Dim reader As SqlDataReader = cmd.ExecuteReader()
            rptProdcuts.DataSource = reader
            rptProdcuts.DataBind()
        Catch ex As Exception
            Debug.WriteLine("Database Error: " & ex.Message)
        Finally
            conn.Close()
        End Try
        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "clearBox", "document.getElementById('" & txtSearch.ClientID & "').value='';", True)
    End Sub

    Protected Sub rptProdcuts_ItemCommand(source As Object, e As RepeaterCommandEventArgs)
        If e.CommandName = "Order" Then
            Dim productId As String = e.CommandArgument.ToString()
            Dim customerId As String = ""
            If Session("CustomerId") IsNot Nothing Then
                customerId = Session("CustomerId").ToString()
            End If
            Response.Redirect("Orders.aspx?ProductID=" & productId & "&CustomerID=" & customerId)
        End If
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs)
        Session.Clear()
        Session.Abandon()
        Response.Redirect("Login.aspx")
    End Sub

End Class

