Imports System

Partial Class HelpPage
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        If Session("Username") Is Nothing Then Response.Redirect("Login.aspx?reason=timeout")
        
        If Not IsPostBack Then 
            ' Page initialization logic
        End If
    End Sub

End Class
