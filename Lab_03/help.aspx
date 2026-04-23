<%@ Page Language="VB" AutoEventWireup="false" %>
    <!DOCTYPE html>
    <html>

    <head runat="server">
        <title>Magical Guidance | Half-Blood Restaurant</title>
        <link rel="stylesheet" href="styles.css" />
    </head>

    <body>
        <div class="container">
            <h2 class="magical-font">How to Use the Portal</h2>
            <p>A guide for wizards and witches navigating our system.</p>

            <nav>
                <a href="index.aspx">Home</a>
                <a href="registration.aspx">Registration</a>
                <a href="search.aspx">Search</a>
                <a href="order.aspx">Order</a>
                <a href="reservation.aspx">Reservation</a>
                <a href="feedback.aspx">Feedback</a>
            </nav>

            <div class="magical-card" style="margin-bottom: 20px;">
                <h3>Customer Registration</h3>
                <p>Go to the <strong>Registration</strong> page to add yourself to the restaurant's records. You can
                    choose to be a Regular, VIP, or New Student.</p>
            </div>

            <div class="magical-card" style="margin-bottom: 20px;">
                <h3>Searching for Magic</h3>
                <p>The <strong>Search</strong> page allows you to look up Menu Items or other Customers. It uses partial
                    matches (e.g., searching "burger" will find "Zinger Burger").</p>
            </div>

            <div class="magical-card" style="margin-bottom: 20px;">
                <h3>Placing Orders</h3>
                <p>Use the <strong>Order</strong> page to summon food. This updates our stocks automatically using
                    magical triggers.</p>
            </div>

            <div class="magical-card" style="margin-bottom: 20px;">
                <h3>Staff Access</h3>
                <p>Staff members can use the <strong>Login</strong> link to verify their credentials. Use
                    'manager/owl123' or 'waiter/broom123' for demonstration.</p>
            </div>

            <div style="margin-top: 20px; text-align: center;">
                <a href="index.aspx" class="btn">Return to Hall</a>
            </div>
        </div>
    </body>

    </html>