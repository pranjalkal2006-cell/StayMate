<%@page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>StayMate - Book Hostel</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/forms.css">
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

    <div class="form-card" style="max-width:500px;">
        <h2>Book Your Stay</h2>

        <% if (request.getAttribute("error") != null) { %>
            <p class="form-error"><%= request.getAttribute("error") %></p>
        <% } %>

        <form action="BookHostelServlet" method="post">
            <input type="hidden" name="hostelId" value="<%= request.getParameter("id") %>">

            <div class="form-group">
                <label>Move-in Date</label>
                <input type="date" name="moveInDate" required>
            </div>

            <div class="form-group">
                <label>Duration (months)</label>
                <input type="number" name="duration" min="1" placeholder="e.g. 6" required>
            </div>

            <div class="form-group">
                <label>Number of Occupants</label>
                <input type="number" name="occupants" min="1" value="1" required>
            </div>

            <div class="form-btn-row">
                <button type="submit" class="btn-primary">Confirm Booking</button>
                <a href="HostelDetailsServlet?id=<%= request.getParameter("id") %>" class="btn-cancel">Cancel</a>
            </div>
        </form>
    </div>

</body>
</html>