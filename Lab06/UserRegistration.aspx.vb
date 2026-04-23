Imports System
Imports System.Configuration
Imports System.Data.SqlClient
Imports System.Diagnostics

Partial Class Registration
    Inherits System.Web.UI.Page

    Dim connString As String = ConfigurationManager.ConnectionStrings("PVFC").ConnectionString

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        If Not IsPostBack Then
            LoadUserInfo()
            LoadExistingCustomerData()
        End If
    End Sub

    Protected Sub LoadExistingCustomerData()
        If Session("CustomerId") IsNot Nothing Then
            Dim customerId As String = Session("CustomerId").ToString()
            Dim conn As New SqlConnection(connString)
            Try
                Dim cmd As New SqlCommand("SELECT Customer_Name, Customer_Address, Customer_City, Customer_State, Postal_Code FROM CUSTOMER_t WHERE Customer_Id = " & customerId, conn)
                conn.Open()
                Dim reader As SqlDataReader = cmd.ExecuteReader()
                If reader.Read() Then
                    txtUpdateName.Text = reader("Customer_Name").ToString()
                    txtUpdateAddress.Text = reader("Customer_Address").ToString()
                    txtUpdateCity.Text = reader("Customer_City").ToString()
                    txtUpdateState.Text = reader("Customer_State").ToString()
                    txtUpdatePostal.Text = reader("Postal_Code").ToString()
                End If
                reader.Close()
            Catch ex As Exception
                Debug.WriteLine("Database Error: " & ex.Message)
            Finally
                conn.Close()
            End Try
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

    Protected Sub btnRegister_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim conn As New SqlConnection(connString)
        Try
            Dim customerId As Integer = New Random().Next(1000, 9999)
            Dim cmd As New SqlCommand("INSERT INTO CUSTOMER_t (Customer_Id, Customer_Name, Customer_Address, Customer_City, Customer_State, Postal_Code) VALUES (" & customerId & ", '" & txtName.Text.Replace("'", "''") & "', '" & txtAddress.Text.Replace("'", "''") & "', '" & txtCity.Text.Replace("'", "''") & "', '" & txtState.Text.Replace("'", "''") & "', '" & txtPostal.Text.Replace("'", "''") & "')", conn)
            conn.Open()
            cmd.ExecuteNonQuery()
            Response.Write("<script>alert('Customer Registered Successfully!');</script>")
        Catch ex As Exception
            Debug.WriteLine("Database Error: " & ex.Message)
        Finally
            conn.Close()
        End Try
    End Sub

    Protected Sub btnUpdate_Click(ByVal sender As Object, ByVal e As EventArgs)
        If Session("CustomerId") Is Nothing Then
            lblUpdateMessage.Text = "Please log in first."
            lblUpdateMessage.CssClass = "update-message error"
            lblUpdateMessage.Visible = True
            Exit Sub
        End If

        Dim customerId As String = Session("CustomerId").ToString()
        Dim conn As New SqlConnection(connString)
        Try
            Dim sql As String = "UPDATE CUSTOMER_t SET " &
                                "Customer_Name = '" & txtUpdateName.Text.Trim().Replace("'", "''") & "', " &
                                "Customer_Address = '" & txtUpdateAddress.Text.Trim().Replace("'", "''") & "', " &
                                "Customer_City = '" & txtUpdateCity.Text.Trim().Replace("'", "''") & "', " &
                                "Customer_State = '" & txtUpdateState.Text.Trim().Replace("'", "''") & "', " &
                                "Postal_Code = '" & txtUpdatePostal.Text.Trim().Replace("'", "''") & "' " &
                                "WHERE Customer_Id = " & customerId

            Dim cmd As New SqlCommand(sql, conn)
            conn.Open()
            cmd.ExecuteNonQuery()
            lblUpdateMessage.Text = "Profile updated successfully!"
            lblUpdateMessage.CssClass = "update-message success"
            lblUpdateMessage.Visible = True
            LoadUserInfo()
        Catch ex As Exception
            lblUpdateMessage.Text = "Update failed: " & ex.Message
            lblUpdateMessage.CssClass = "update-message error"
            lblUpdateMessage.Visible = True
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

