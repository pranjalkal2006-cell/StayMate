<%@page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List, java.util.Map"%>
<!DOCTYPE html>
<html>
<head>
    <title>StayMate - My Wishlist</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .hostel-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
            max-width: 1100px;
            margin: 40px auto 60px auto;
            padding: 0 20px;
        }
        .hostel-card {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }
        .hostel-card img { width: 100%; height: 180px; object-fit: cover; }
        .hostel-card-body { padding: 18px; }
        .hostel-card-body h3 { color: #0d3b4c; margin-bottom: 6px; }
        .hostel-card-body p { color: #666; font-size: 14px; margin-bottom: 4px; }
        .hostel-card-body .rent { color: #ff7a45; font-weight: bold; font-size: 18px; margin: 10px 0; }
        .hostel-card-body a {
            display: block;
            text-align: center;
            background-color: #0d3b4c;
            color: #fff;
            padding: 10px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
            margin-top: 10px;
        }
        .no-results { text-align: center; padding: 60px; color: #666; }
        .page-title { max-width: 1100px; margin: 30px auto 0 auto; padding: 0 20px; color: #0d3b4c; }
    </style>
</head>
<body style="background:#f0f2f5;">

    <nav class="navbar">
        <div class="logo">StayMate</div>
        <ul class="nav-links">
            <li><a href="StudentDashboardServlet">Dashboard</a></li>
            <li><a href="BrowseHostelsServlet">Browse</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        </ul>
    </nav>

    <h2 class="page-title">My Wishlist</h2>

    <%
        List<Map<String, Object>> hostelList = (List<Map<String, Object>>) request.getAttribute("hostelList");
    %>

    <% if (hostelList == null || hostelList.isEmpty()) { %>
        <div class="no-results">
            <h3>No saved hostels yet</h3>
            <p>Browse hostels and tap Save to add them here.</p>
        </div>
    <% } else { %>
        <div class="hostel-grid">
            <% for (Map<String, Object> hostel : hostelList) { %>
                <div class="hostel-card">
                    <img src="<%= hostel.get("thumbnail") %>" alt="<%= hostel.get("name") %>">
                    <div class="hostel-card-body">
                        <h3><%= hostel.get("name") %></h3>
                        <p><%= hostel.get("city") %></p>
                        <p><%= hostel.get("roomType") %> · <%= hostel.get("availableSeats") %> seats available</p>
                        <div class="rent">₹<%= hostel.get("rent") %> / month</div>
                        <a href="HostelDetailsServlet?id=<%= hostel.get("hostelId") %>">View Details</a>
                    </div>
                </div>
            <% } %>
        </div>
    <% } %>

</body>
</html>