<%@ Page Language="VB" AutoEventWireup="false" %>
    <!DOCTYPE html>
    <html>

    <head runat="server">
        <title>The Half-Blood Restaurant</title>
        <link rel="stylesheet" href="styles.css" />
    </head>

    <body>
        <div class="container text-center">
            <h1 class="magical-font">The Half-Blood Restaurant</h1>
            <p>Welcome to the most magical dining experience in the wizarding world.</p>

            <nav>
                <a href="index.aspx">Home</a>
                <a href="registration.aspx">Registration</a>
                <a href="search.aspx">Search</a>
                <a href="order.aspx">Order</a>
                <a href="reservation.aspx">Reservation</a>
                <a href="feedback.aspx">Feedback</a>
                <a href="login.aspx">Staff Login</a>
            </nav>

            <div class="menu-grid">
                <div class="magical-card">
                    <h3>Marauder's Menu</h3>
                    <p>Explore our selection of magical delicacies and potions.</p>
                    <a href="search.aspx" class="btn">View Menu</a>
                </div>
                <div class="magical-card">
                    <h3>Join the Club</h3>
                    <p>Register as a regular or VIP customer to earn galleons.</p>
                    <a href="registration.aspx" class="btn">Register</a>
                </div>
                <div class="magical-card">
                    <h3>Book a Table</h3>
                    <p>Reserve your spot at the Great Hall or the Three Broomsticks.</p>
                    <a href="reservation.aspx" class="btn">Reserve</a>
                </div>
            </div>

            <div style="margin-top: 40px;">
                <a href="dashboard.html" class="btn" style="background: transparent;">Back to Dashboard</a>
            </div>
        </div>
    </body>

    </html>