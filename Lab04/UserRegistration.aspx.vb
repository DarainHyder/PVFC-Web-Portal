Imports System
Imports System.Configuration
Imports System.Data.SqlClient
Imports System.Diagnostics

Partial Class Registration
    Inherits System.Web.UI.Page

    Dim connString As String = ConfigurationManager.ConnectionStrings("PVFC").ConnectionString

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) 
        ' Visibility is handled in the .aspx markup
    End Sub

    Protected Sub btnRegister_Click(ByVal sender As Object, ByVal e As EventArgs)
        ' Logic for registration
        Dim conn As New SqlConnection(connString)
        Try
            Dim customerId As Integer = New Random().Next(1000, 9999)
            Dim cmd As New SqlCommand
            cmd.Connection = conn
            cmd.CommandText = "INSERT INTO CUSTOMER_t (Customer_Id, Customer_Name, Customer_Address, Customer_City, Customer_State, Postal_Code) VALUES (" & customerId & ", '" & txtName.Text & "', '" & txtAddress.Text & "', '" & txtCity.Text & "', '" & txtState.Text & "', '" & txtPostal.Text & "')"
            conn.Open()
            cmd.ExecuteNonQuery()
            Response.Write("<script>alert('Customer Registered Successfully!');</script>")
        Catch ex As Exception
            Debug.WriteLine("Database Error: " & ex.Message)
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

