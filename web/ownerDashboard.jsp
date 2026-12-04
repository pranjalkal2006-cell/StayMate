<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.staymate.util.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>StayMate - Owner Dashboard</title>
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
        .dash-card h3 { color: #0d3b4c; font-size: 17px; }
        .dash-card p { color: #777; font-size: 13.5px; }

        .dash-card.primary { background: linear-gradient(135deg, #0d3b4c, #1b6b7a); color: #fff; }
        .dash-card.primary h3, .dash-card.primary p { color: #fff; }

        .success-banner {
            background: #d4edda;
            color: #155724;
            padding: 14px 20px;
            border-radius: 8px;
            font-weight: 600;
            margin-bottom: 25px;
        }
        .error-banner {
            background: #f8d7da;
            color: #721c24;
            padding: 14px 20px;
            border-radius: 8px;
            font-weight: 600;
            margin-bottom: 25px;
        }

        .section-title { color: #0d3b4c; font-size: 22px; margin: 45px 0 18px; }
        .my-hostel {
            background: #fff;
            border-radius: 12px;
            padding: 18px 24px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.06);
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            margin-bottom: 14px;
        }
        .my-hostel h4 { color: #0d3b4c; font-size: 17px; margin-bottom: 4px; }
        .my-hostel p { color: #777; font-size: 13.5px; }
        .my-hostel .actions { display: flex; gap: 10px; align-items: center; }
        .my-hostel .view-btn {
            background: #0d3b4c;
            color: #fff;
            padding: 8px 16px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
            font-size: 14px;
        }
        .my-hostel .delete-btn {
            background: #e74c3c;
            color: #fff;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            font-size: 14px;
        }
        .my-hostel .delete-btn:hover { background: #c0392b; }
        .empty-note { color: #777; font-size: 14.5px; }
    </style>
</head>
<body style="background:#f0f2f5;">

    <nav class="navbar">
        <div class="logo">StayMate</div>
        <ul class="nav-links">
            <li><a href="index.html">Home</a></li>
            <li><a href="addHostel.jsp">Add Hostel</a></li>
            <li><a href="OwnerBookingsServlet">Booking Requests</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        </ul>
    </nav>

    <div class="dash-wrap">
        <div class="dash-header">
            <h1>Welcome, <%= session.getAttribute("userName") %></h1>
            <p>Manage your hostel listings and booking requests here.</p>
        </div>

        <% if ("true".equals(request.getParameter("added"))) { %>
            <p class="success-banner">✓ Hostel added successfully!</p>
        <% } %>
        <% if ("true".equals(request.getParameter("deleted"))) { %>
            <p class="success-banner">✓ Hostel deleted successfully!</p>
        <% } %>
        <% if ("true".equals(request.getParameter("deleteError"))) { %>
            <p class="error-banner">Could not delete the hostel. Please try again.</p>
        <% } %>

        <div class="dash-grid">
            <a href="addHostel.jsp" class="dash-card primary">
                <div class="icon">🏠</div>
                <h3>+ Add New Hostel</h3>
                <p>List a new hostel with photos and details.</p>
            </a>

            <a href="OwnerBookingsServlet" class="dash-card">
                <div class="icon">📋</div>
                <h3>Booking Requests</h3>
                <p>Review and respond to student booking requests.</p>
            </a>
        </div>

        <h2 class="section-title">My Hostels</h2>

        <%
            Object ownerIdObj = session.getAttribute("userId");
            boolean hasHostels = false;
            boolean loadFailed = false;

            if (ownerIdObj != null) {
                int ownerId = Integer.parseInt(ownerIdObj.toString());
                Connection conn = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                try {
                    conn = DBConnection.getConnection();
                    ps = conn.prepareStatement(
                        "SELECT hostel_id, name, city, rent FROM hostels WHERE owner_id = ? ORDER BY hostel_id DESC");
                    ps.setInt(1, ownerId);
                    rs = ps.executeQuery();

                    while (rs.next()) {
                        hasHostels = true;
                        int hId = rs.getInt("hostel_id");
        %>
                        <div class="my-hostel">
                            <div>
                                <h4><%= rs.getString("name") %></h4>
                                <p><%= rs.getString("city") %> · ₹<%= rs.getDouble("rent") %> / month</p>
                            </div>
                            <div class="actions">
                                <a class="view-btn" href="HostelDetailsServlet?id=<%= hId %>">View</a>
                                <form action="DeleteHostelServlet" method="post" style="margin:0;"
                                      onsubmit="return confirm('Delete this hostel permanently? Its photos and bookings will also be removed.');">
                                    <input type="hidden" name="hostelId" value="<%= hId %>">
                                    <button type="submit" class="delete-btn">Delete</button>
                                </form>
                            </div>
                        </div>
        <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                    loadFailed = true;
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception ignore) { }
                    try { if (ps != null) ps.close(); } catch (Exception ignore) { }
                    try { if (conn != null) conn.close(); } catch (Exception ignore) { }
                }
            }

            if (loadFailed) {
        %>
                <p class="error-banner">Could not load your hostels.</p>
        <%
            } else if (!hasHostels) {
        %>
                <p class="empty-note">You haven't added any hostels yet.</p>
        <%
            }
        %>
    </div>

</body>
</html>