Imports System.Diagnostics
Imports System.Configuration
Imports System.Data.SqlClient

Partial Class Catalog
    Inherits System.Web.UI.Page

    Dim connString As String = ConfigurationManager.ConnectionStrings("PVFC").ConnectionString

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs)
        If Session("User_Role") <> "admin" Then
            Response.Redirect("Login.aspx")
        End If

        If Not IsPostBack Then
            LoadUserInfo()
        End If
    End Sub

    Protected Sub LoadUserInfo()
        If Session("CustomerId") IsNot Nothing Then
            Dim customerId As String = Session("CustomerId").ToString()
            Dim conn As New SqlConnection(connString)
            Try
                Dim cmd As New SqlCommand("SELECT Customer_Name FROM CUSTOMER_t WHERE Customer_Id = " & customerId, conn)
                conn.Open()
                Dim reader As SqlDataReader = cmd.ExecuteReader()
                If reader.Read() Then
                    
                    
                End If
                reader.Close()
            Catch ex As Exception
                Debug.WriteLine("Database Error: " & ex.Message)
                
                
            Finally
                conn.Close()
            End Try
        End If
    End Sub

    Protected Sub btnUpdateProduct_Click(ByVal sender As Object, ByVal e As System.EventArgs)
        Dim productId As Integer
        Dim price As Decimal
        If Not Integer.TryParse(txtProductId.Text.Trim(), productId) Or Not Decimal.TryParse(txtPrice.Text.Trim(), price) Then
            lblMessage.Text = "Invalid input data."
            lblMessage.ForeColor = Drawing.Color.Red
            Exit Sub
        End If
        Dim conn As New SqlConnection(connString)
        Try
            conn.Open()
            Dim cmd As New SqlCommand("UPDATE PRODUCT_t SET Product_Description = '" & txtDescription.Text.Replace("'", "''") & "', Product_Finish = '" & txtFinish.Text.Replace("'", "''") & "', Standard_Price = " & price & " WHERE Product_Id = " & productId, conn)
            cmd.ExecuteNonQuery()
            lblMessage.Text = "Product updated successfully!"
            lblMessage.ForeColor = Drawing.Color.Green
        Catch ex As Exception
            lblMessage.Text = "Error: " & ex.Message
            lblMessage.ForeColor = Drawing.Color.Red
        Finally
            conn.Close()
        End Try
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs)
        Session.Clear()
        Session.Abandon()
        Response.Redirect("Login.aspx")
    End Sub

End Class

