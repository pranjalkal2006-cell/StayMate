<%@page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List, java.util.Map"%>
<!DOCTYPE html>
<html>
<head>
    <title>StayMate - Browse Hostels</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/forms.css">
    <style>
        .filter-bar {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            align-items: end;
            background: #fff;
            padding: 25px 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            max-width: 1100px;
            margin: 30px auto;
        }
        .filter-bar .form-group { flex: 1; min-width: 140px; margin-bottom: 0; }
        .filter-bar button {
            background-color: #ff7a45;
            color: #fff;
            border: none;
            padding: 12px 28px;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
            height: 44px;
        }
        .filter-bar button:hover { background-color: #e5652d; }

        .hostel-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
            max-width: 1100px;
            margin: 0 auto 60px auto;
            padding: 0 20px;
        }
        .hostel-card {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            transition: transform 0.2s;
        }
        .hostel-card:hover { transform: translateY(-4px); }
        .hostel-card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }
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
        .hostel-card-body a:hover { background-color: #1b6b7a; }
        .no-results { text-align: center; padding: 60px; color: #666; }
    </style>
</head>
<body style="background:#f0f2f5;">

    <nav class="navbar">
        <div class="logo">StayMate</div>
        <ul class="nav-links">
            <li><a href="studentDashboard.jsp">Dashboard</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        </ul>
    </nav>

    <form class="filter-bar" action="BrowseHostelsServlet" method="get">
        <div class="form-group">
            <label>City</label>
            <input type="text" name="city" placeholder="e.g. Pune" value="<%= request.getParameter("city") != null ? request.getParameter("city") : "" %>">
        </div>
        <div class="form-group">
            <label>Min Rent</label>
            <input type="number" name="minRent" placeholder="0" value="<%= request.getParameter("minRent") != null ? request.getParameter("minRent") : "" %>">
        </div>
        <div class="form-group">
            <label>Max Rent</label>
            <input type="number" name="maxRent" placeholder="20000" value="<%= request.getParameter("maxRent") != null ? request.getParameter("maxRent") : "" %>">
        </div>
        <div class="form-group">
            <label>Room Type</label>
            <select name="roomType">
                <option value="">Any</option>
                <option value="single">Single</option>
                <option value="double">Double Sharing</option>
                <option value="triple">Triple Sharing</option>
                <option value="dormitory">Dormitory</option>
            </select>
        </div>
        <button type="submit">Search</button>
    </form>

    <%
        List<Map<String, Object>> hostelList = (List<Map<String, Object>>) request.getAttribute("hostelList");
    %>

    <% if (hostelList == null || hostelList.isEmpty()) { %>
        <div class="no-results">
            <h3>No hostels found</h3>
            <p>Try adjusting your filters, or check back later.</p>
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