<%@ Page Language="VB" AutoEventWireup="false" %>
    <script runat="server">
    Protected Sub btnLogin_Click(sender As Object, e As EventArgs)
        ' Simulation of role-based access control
        If txtUser.Text.ToLower() = "manager" And txtPass.Text = "owl123" Then
        lblStatus.Text = "Welcome, High Inquisitor (Manager). You have full control."
        lblStatus.CssClass = "status-msg success"
        ElseIf txtUser.Text.ToLower() = "waiter" And txtPass.Text = "broom123" Then
        lblStatus.Text = "Welcome, Prefect (Waiter). You can take orders."
        lblStatus.CssClass = "status-msg success"
        Else
        lblStatus.Text = "Protego! Access Denied. Wrong credentials."
        lblStatus.CssClass = "status-msg error"
        End If
    End Sub
    </script>
    <!DOCTYPE html>
    <html>

    <head runat="server">
        <title>Staff Login | Half-Blood Restaurant</title>
        <link rel="stylesheet" href="styles.css" />
    </head>

    <body>
        <div class="container" style="max-width: 400px;">
            <h2 class="magical-font">Staff Portal</h2>
            <p>Identify yourself to bypass the enchantments.</p>

            <form id="form1" runat="server">
                <asp:Label ID="lblStatus" runat="server" CssClass="status-msg" EnableViewState="false"></asp:Label>

                <div class="form-group">
                    <label>Username</label>
                    <asp:TextBox ID="txtUser" runat="server" placeholder="manager or waiter"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <asp:TextBox ID="txtPass" runat="server" TextMode="Password" placeholder="owl123 or broom123">
                    </asp:TextBox>
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="Log In" OnClick="btnLogin_Click" CssClass="btn"
                    Width="100%" />
            </form>

            <div style="margin-top: 20px; text-align: center;">
                <a href="index.aspx" style="color: var(--gold);">Return to Hall</a>
            </div>
        </div>
    </body>

    </html>