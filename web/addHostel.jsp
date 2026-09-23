<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>StayMate - Add Hostel</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/forms.css">
</head>
<body style="background:#f0f2f5;">

    <nav class="navbar">
        <div class="logo">StayMate</div>
        <ul class="nav-links">
            <li><a href="ownerDashboard.jsp">Dashboard</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        </ul>
    </nav>

    <div class="form-card">
        <h2>Add Your Hostel</h2>

        <% if (request.getAttribute("error") != null) { %>
            <p class="form-error"><%= request.getAttribute("error") %></p>
        <% } %>

        <form action="AddHostelServlet" method="post" enctype="multipart/form-data">

            <div class="form-grid">

                <div class="form-group">
                    <label>Hostel Name</label>
                    <input type="text" name="name" placeholder="e.g. Sunrise PG" required>
                </div>

                <div class="form-group">
                    <label>City</label>
                    <input type="text" name="city" placeholder="e.g. Pune" required>
                </div>

                <div class="form-group full-width">
                    <label>Address</label>
                    <input type="text" name="address" placeholder="Full address" required>
                </div>

                <div class="form-group">
                    <label>Monthly Rent (₹)</label>
                    <input type="number" name="rent" placeholder="e.g. 8000" required>
                </div>

                <div class="form-group">
                    <label>Room Type</label>
                    <select name="roomType" required>
                        <option value="" disabled selected>Select</option>
                        <option value="single">Single</option>
                        <option value="double">Double Sharing</option>
                        <option value="triple">Triple Sharing</option>
                        <option value="dormitory">Dormitory</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Total Seats</label>
                    <input type="number" name="totalSeats" placeholder="e.g. 4" required>
                </div>

                <div class="form-group full-width">
                    <label>Description</label>
                    <textarea name="description" rows="3" placeholder="Tell students what makes this hostel great..."></textarea>
                </div>

            </div>

            <h3>Photos</h3>

            <div class="form-grid">

                <div class="form-group">
                    <label>Outside View</label>
                    <input type="file" name="outsidePhoto" accept="image/*" required>
                </div>

                <div class="form-group">
                    <label>Inside / Room</label>
                    <input type="file" name="insidePhoto" accept="image/*" required>
                </div>

                <div class="form-group">
                    <label>Mess</label>
                    <input type="file" name="messPhoto" accept="image/*" required>
                </div>

                <div class="form-group">
                    <label>Mess Menu</label>
                    <input type="file" name="messMenuPhoto" accept="image/*" required>
                </div>

                <div class="form-group">
                    <label>Library / Study Area</label>
                    <input type="file" name="libraryPhoto" accept="image/*" required>
                </div>

                <div class="form-group">
                    <label>Timespend Area</label>
                    <input type="file" name="timespendPhoto" accept="image/*" required>
                </div>

                <div class="form-group">
                    <label>Washroom</label>
                    <input type="file" name="washroomPhoto" accept="image/*" required>
                </div>

            </div>

            <div class="form-btn-row">
                <button type="submit" class="btn-primary">Add Hostel</button>
                <a href="ownerDashboard.jsp" class="btn-cancel">Cancel</a>
            </div>

        </form>
    </div>

</body>
</html>