Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Public Class DBHelper
    Private Shared ConnString As String = ConfigurationManager.ConnectionStrings("HalfBloodConn").ConnectionString

    Public Shared Function GetDataTable(query As String) As DataTable
        Dim dt As New DataTable()
        Using conn As New SqlConnection(ConnString)
            Using cmd As New SqlCommand(query, conn)
                Dim adapter As New SqlDataAdapter(cmd)
                adapter.Fill(dt)
            End Using
        End Using
        Return dt
    End Function

    Public Shared Function ExecuteNonQuery(query As String, Optional sqlParams As SqlParameter() = Nothing) As Integer
        Using conn As New SqlConnection(ConnString)
            Using cmd As New SqlCommand(query, conn)
                If sqlParams IsNot Nothing Then
                    cmd.Parameters.AddRange(sqlParams)
                End If
                conn.Open()
                Return cmd.ExecuteNonQuery()
            End Using
        End Using
    End Function

    Public Shared Function ExecuteScalar(query As String, Optional sqlParams As SqlParameter() = Nothing) As Object
        Using conn As New SqlConnection(ConnString)
            Using cmd As New SqlCommand(query, conn)
                If sqlParams IsNot Nothing Then
                    cmd.Parameters.AddRange(sqlParams)
                End If
                conn.Open()
                Return cmd.ExecuteScalar()
            End Using
        End Using
    End Function

    Public Shared Function ExecuteStoredProcedure(procName As String, Optional sqlParams As SqlParameter() = Nothing) As Integer
        Using conn As New SqlConnection(ConnString)
            Using cmd As New SqlCommand(procName, conn)
                cmd.CommandType = CommandType.StoredProcedure
                If sqlParams IsNot Nothing Then
                    cmd.Parameters.AddRange(sqlParams)
                End If
                conn.Open()
                Return cmd.ExecuteNonQuery()
            End Using
        End Using
    End Function
End Class

