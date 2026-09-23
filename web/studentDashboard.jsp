<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>StayMate - Student Dashboard</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .dash-wrap { max-width: 900px; margin: 0 auto; padding: 50px 20px; }
        .dash-header { margin-bottom: 35px; }
        .dash-header h1 { color: #0d3b4c; font-size: 30px; margin-bottom: 6px; }
        .dash-header p { color: #666; font-size: 15px; }

        .dash-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
        }
        .dash-card {
            background: #fff;
            border-radius: 12px;
            padding: 28px 24px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.06);
            text-decoration: none;
            display: flex;
            flex-direction: column;
            gap: 10px;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .dash-card:hover { transform: translateY(-3px); box-shadow: 0 6px 20px rgba(0,0,0,0.1); }

        .dash-card .icon { font-size: 28px; }
        .dash-card h3 { color: #0d3b4c; font-size: 17px; display: flex; align-items: center; gap: 8px; }
        .dash-card p { color: #777; font-size: 13.5px; }

        .dash-card.primary { background: linear-gradient(135deg, #0d3b4c, #1b6b7a); color: #fff; }
        .dash-card.primary h3, .dash-card.primary p { color: #fff; }

        .update-badge {
            background: #ff7a45;
            color: #fff;
            border-radius: 12px;
            padding: 2px 10px;
            font-size: 11.5px;
            font-weight: bold;
        }
    </style>
</head>
<body style="background:#f0f2f5;">

    <nav class="navbar">
        <div class="logo">StayMate</div>
        <ul class="nav-links">
            <li><a href="index.html">Home</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        </ul>
    </nav>

    <div class="dash-wrap">
        <div class="dash-header">
            <h1>Welcome, <%= session.getAttribute("userName") %></h1>
            <p>Ready to find your next place?</p>
        </div>

        <div class="dash-grid">
            <a href="BrowseHostelsServlet" class="dash-card primary">
                <div class="icon">🔍</div>
                <h3>Browse Hostels</h3>
                <p>Search hostels by city, budget, and room type.</p>
            </a>

            <a href="MyBookingsServlet" class="dash-card">
                <div class="icon">📋</div>
                <h3>My Bookings
                    <% Integer updateCount = (Integer) request.getAttribute("updateCount");
                       if (updateCount != null && updateCount > 0) { %>
                        <span class="update-badge"><%= updateCount %> update<%= updateCount > 1 ? "s" : "" %></span>
                    <% } %>
                </h3>
                <p>Track the status of your booking requests.</p>
            </a>

            <a href="MyWishlistServlet" class="dash-card">
                <div class="icon">❤️</div>
                <h3>My Wishlist</h3>
                <p>Hostels you've saved to compare later.</p>
            </a>
        </div>
    </div>

</body>
</html>