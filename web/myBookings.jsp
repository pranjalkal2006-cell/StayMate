<%@page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List, java.util.Map"%>
<!DOCTYPE html>
<html>
<head>
    <title>StayMate - My Bookings</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .bookings-wrap { max-width: 800px; margin: 40px auto; padding: 0 20px; }
        .bookings-wrap h2 { color: #0d3b4c; margin-bottom: 25px; font-size: 28px; }

        .booking-card {
            background: #fff;
            border-radius: 10px;
            padding: 22px 28px;
            margin-bottom: 16px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.06);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            border-left: 5px solid #ccc;
            transition: box-shadow 0.2s;
        }
        .booking-card:hover { box-shadow: 0 4px 18px rgba(0,0,0,0.1); }

        .booking-card.border-Pending { border-left-color: #f0ad4e; }
        .booking-card.border-Confirmed { border-left-color: #27ae60; }
        .booking-card.border-Rejected { border-left-color: #e74c3c; }
        .booking-card.border-Cancelled { border-left-color: #999; }

        .booking-info h3 { color: #0d3b4c; margin-bottom: 6px; font-size: 18px; }
        .booking-info p { color: #666; font-size: 13.5px; margin-bottom: 3px; }
        .booking-info p .icon { margin-right: 5px; }

        .booking-right { display: flex; flex-direction: column; align-items: flex-end; gap: 8px; }

        .status-badge {
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 11.5px;
            font-weight: bold;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }
        .status-Pending { background: #fff3cd; color: #856404; }
        .status-Confirmed { background: #d4edda; color: #155724; }
        .status-Rejected { background: #f8d7da; color: #721c24; }
        .status-Cancelled { background: #e2e3e5; color: #555; }

        .cancel-link {
            font-size: 12.5px;
            color: #e74c3c;
            text-decoration: none;
            font-weight: 600;
        }
        .cancel-link:hover { text-decoration: underline; }

        .success-msg {
            background: #d4edda;
            color: #155724;
            text-align: center;
            padding: 14px;
            border-radius: 8px;
            font-weight: 600;
            margin-bottom: 25px;
        }
        .empty-state { text-align: center; padding: 60px 20px; color: #888; }
        .empty-state a {
            display: inline-block;
            margin-top: 15px;
            background: #ff7a45;
            color: #fff;
            padding: 12px 28px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }
    </style>
</head>
<body style="background:#f0f2f5;">

    <nav class="navbar">
        <div class="logo">StayMate</div>
        <ul class="nav-links">
            <li><a href="studentDashboard.jsp">Dashboard</a></li>
            <li><a href="BrowseHostelsServlet">Browse</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        </ul>
    </nav>

    <div class="bookings-wrap">
        <h2>My Bookings</h2>

        <% if ("true".equals(request.getParameter("booked"))) { %>
            <p class="success-msg">✓ Booking request sent! Waiting for owner confirmation.</p>
        <% } %>
        <% if ("true".equals(request.getParameter("cancelled"))) { %>
            <p class="success-msg" style="background:#e2e3e5; color:#555;">Booking cancelled.</p>
        <% } %>

        <%
            List<Map<String, Object>> bookings = (List<Map<String, Object>>) request.getAttribute("bookings");
        %>

        <% if (bookings == null || bookings.isEmpty()) { %>
            <div class="empty-state">
                <p>You haven't booked any hostels yet.</p>
                <a href="BrowseHostelsServlet">Browse Hostels</a>
            </div>
        <% } else { %>
            <% for (Map<String, Object> b : bookings) {
                String status = (String) b.get("status");
            %>
                <div class="booking-card border-<%= status %>">
                    <div class="booking-info">
                        <h3><%= b.get("hostelName") %></h3>
                        <p><span class="icon">📅</span>Move-in: <%= b.get("moveInDate") %></p>
                        <p><span class="icon">🕐</span><%= b.get("duration") %> months · <%= b.get("occupants") %> occupant(s)</p>
                    </div>
                    <div class="booking-right">
                        <span class="status-badge status-<%= status %>"><%= status %></span>
                        <% if ("Pending".equals(status) || "Confirmed".equals(status)) { %>
                            <a class="cancel-link" href="CancelBookingServlet?id=<%= b.get("bookingId") %>" onclick="return confirm('Cancel this booking?')">Cancel Booking</a>
                        <% } %>
                    </div>
                </div>
            <% } %>
        <% } %>
    </div>

</body>
</html>