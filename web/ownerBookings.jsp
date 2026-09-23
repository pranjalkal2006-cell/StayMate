<%@page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List, java.util.Map"%>
<!DOCTYPE html>
<html>
<head>
    <title>StayMate - Booking Requests</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .bookings-wrap { max-width: 850px; margin: 40px auto; padding: 0 20px; }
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
            gap: 14px;
            border-left: 5px solid #ccc;
        }
        .booking-card.border-Pending { border-left-color: #f0ad4e; }
        .booking-card.border-Confirmed { border-left-color: #27ae60; }
        .booking-card.border-Rejected { border-left-color: #e74c3c; }
        .booking-card.border-Cancelled { border-left-color: #999; }

        .booking-info h3 { color: #0d3b4c; margin-bottom: 6px; font-size: 18px; }
        .booking-info p { color: #666; font-size: 13.5px; margin-bottom: 3px; }

        .booking-right { display: flex; flex-direction: column; align-items: flex-end; gap: 10px; }

        .status-badge {
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 11.5px;
            font-weight: bold;
            text-transform: uppercase;
        }
        .status-Pending { background: #fff3cd; color: #856404; }
        .status-Confirmed { background: #d4edda; color: #155724; }
        .status-Rejected { background: #f8d7da; color: #721c24; }
        .status-Cancelled { background: #e2e3e5; color: #555; }

        .action-btns { display: flex; gap: 8px; }
        .btn-accept, .btn-reject {
            padding: 8px 18px;
            border-radius: 6px;
            font-size: 12.5px;
            font-weight: bold;
            text-decoration: none;
            border: none;
            cursor: pointer;
        }
        .btn-accept { background: #27ae60; color: #fff; }
        .btn-accept:hover { background: #219150; }
        .btn-reject { background: #e74c3c; color: #fff; }
        .btn-reject:hover { background: #c0392b; }

        .empty-state { text-align: center; padding: 60px 20px; color: #888; }
    </style>
</head>
<body style="background:#f0f2f5;">

    <nav class="navbar">
        <div class="logo">StayMate</div>
        <ul class="nav-links">
            <li><a href="ownerDashboard.jsp">Dashboard</a></li>
            <li><a href="addHostel.jsp">Add Hostel</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        </ul>
    </nav>

    <div class="bookings-wrap">
        <h2>Booking Requests</h2>

        <%
            List<Map<String, Object>> bookings = (List<Map<String, Object>>) request.getAttribute("bookings");
        %>

        <% if (bookings == null || bookings.isEmpty()) { %>
            <div class="empty-state">
                <p>No booking requests yet.</p>
            </div>
        <% } else { %>
            <% for (Map<String, Object> b : bookings) {
                String status = (String) b.get("status");
            %>
                <div class="booking-card border-<%= status %>">
                    <div class="booking-info">
                        <h3><%= b.get("hostelName") %></h3>
                        <p>Student: <%= b.get("studentName") %> · <%= b.get("studentContact") %></p>
                        <p>Move-in: <%= b.get("moveInDate") %> · <%= b.get("duration") %> months · <%= b.get("occupants") %> occupant(s)</p>
                    </div>
                    <div class="booking-right">
                        <span class="status-badge status-<%= status %>"><%= status %></span>
                        <% if ("Pending".equals(status)) { %>
                            <div class="action-btns">
                                <a class="btn-accept" href="UpdateBookingStatusServlet?id=<%= b.get("bookingId") %>&status=Confirmed">Accept</a>
                                <a class="btn-reject" href="UpdateBookingStatusServlet?id=<%= b.get("bookingId") %>&status=Rejected">Reject</a>
                            </div>
                        <% } %>
                    </div>
                </div>
            <% } %>
        <% } %>
    </div>

</body>
</html>