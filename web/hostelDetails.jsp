<%@page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html>
<head>
    <title>StayMate - Hostel Details</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .details-wrap {
            max-width: 900px;
            margin: 40px auto;
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }
        .gallery-main {
            background: #f4f4f4;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 420px;
            border-radius: 12px 12px 0 0;
            overflow: hidden;
        }
        .gallery-main img {
            max-width: 100%;
            max-height: 100%;
            width: auto;
            height: auto;
            object-fit: contain;
            display: block;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
        }
        .tab-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            padding: 15px 25px;
            background: #f7f7f7;
            border-bottom: 1px solid #eee;
        }
        .tab-btn {
            padding: 8px 16px;
            border: 1px solid #ccc;
            border-radius: 20px;
            background: #fff;
            cursor: pointer;
            font-size: 13px;
            font-weight: bold;
            color: #0d3b4c;
        }
        .tab-btn.active {
            background: #ff7a45;
            color: #fff;
            border-color: #ff7a45;
        }
        .details-body { padding: 30px; }
        .details-body h1 { color: #0d3b4c; margin-bottom: 8px; }
        .details-body .meta { color: #666; margin-bottom: 15px; }
        .details-body .rent { color: #ff7a45; font-size: 26px; font-weight: bold; margin: 15px 0; }
        .details-body .desc { color: #444; line-height: 1.6; margin-bottom: 25px; }
        .book-btn {
            display: inline-block;
            background: #0d3b4c;
            color: #fff;
            padding: 14px 36px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }
        .book-btn:hover { background: #1b6b7a; }

        .reviews-section { padding: 0 30px 30px 30px; border-top: 1px solid #eee; margin-top: 10px; }
        .reviews-section h2 { color: #0d3b4c; margin: 25px 0 15px 0; font-size: 20px; }
        .avg-rating { display: flex; align-items: center; gap: 10px; margin-bottom: 20px; }
        .avg-rating .stars { color: #f0ad4e; font-size: 20px; }
        .avg-rating .count { color: #666; font-size: 14px; }
        .review-card { background: #f9f9f9; border-radius: 8px; padding: 16px 20px; margin-bottom: 12px; }
        .review-card .stars { color: #f0ad4e; font-size: 14px; margin-bottom: 5px; }
        .review-card .name { font-weight: bold; color: #0d3b4c; font-size: 13px; }
        .review-card .comment { color: #444; font-size: 14px; margin-top: 5px; }
        .review-form { background: #f4f4f4; border-radius: 10px; padding: 20px; margin-top: 20px; }
        .review-form select, .review-form textarea {
            width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 6px;
            margin-bottom: 10px; font-family: inherit;
        }
        .review-form button {
            background: #ff7a45; color: #fff; border: none; padding: 10px 24px;
            border-radius: 6px; font-weight: bold; cursor: pointer;
        }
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

    <%
        Map<String, String> photoMap = (Map<String, String>) request.getAttribute("photoMap");
        String[][] categories = {
            {"outside", "Outside"},
            {"inside", "Inside"},
            {"mess", "Mess"},
            {"mess_menu", "Mess Menu"},
            {"library", "Library"},
            {"timespend", "Timespend Area"},
            {"washroom", "Washroom"}
        };
        String firstImage = photoMap != null && !photoMap.isEmpty() ? photoMap.values().iterator().next() : "images/site/no-image.jpg";
    %>

    <div class="details-wrap">

        <div class="gallery-main">
            <img id="mainPhoto" class="fit-cover" src="<%= firstImage %>" alt="Hostel photo">
        </div>

        <div class="tab-bar">
            <% for (String[] cat : categories) {
                if (photoMap != null && photoMap.containsKey(cat[0])) { %>
                    <button class="tab-btn" onclick="showPhoto('<%= photoMap.get(cat[0]) %>', this, '<%= cat[0] %>')"><%= cat[1] %></button>
            <%  }
            } %>
        </div>

        <div class="details-body">
            <h1><%= request.getAttribute("name") %></h1>
            <p class="meta"><%= request.getAttribute("address") %>, <%= request.getAttribute("city") %></p>
            <p class="meta"><%= request.getAttribute("roomType") %> · <%= request.getAttribute("availableSeats") %> seats available</p>

            <div class="rent">₹<%= request.getAttribute("rent") %> / month</div>

            <p class="desc"><%= request.getAttribute("description") %></p>

            <div style="display:flex; gap:12px; align-items:center;">
                <a href="bookHostel.jsp?id=<%= request.getAttribute("hostelId") %>" class="book-btn">Book Now</a>
                <a href="ToggleWishlistServlet?hostelId=<%= request.getAttribute("hostelId") %>"
                   style="padding:14px 20px; border-radius:6px; border:2px solid #0d3b4c; text-decoration:none; font-size:20px;
                          color: <%= Boolean.TRUE.equals(request.getAttribute("isWishlisted")) ? "#e74c3c" : "#0d3b4c" %>;">
                    <%= Boolean.TRUE.equals(request.getAttribute("isWishlisted")) ? "♥ Saved" : "♡ Save" %>
                </a>
            </div>
        </div>

        <div class="reviews-section">
            <h2>Reviews</h2>

            <%
                Double avgRating = (Double) request.getAttribute("avgRating");
                Integer reviewCount = (Integer) request.getAttribute("reviewCount");
            %>
            <% if (reviewCount != null && reviewCount > 0) { %>
                <div class="avg-rating">
                    <span class="stars">★ <%= avgRating %></span>
                    <span class="count">(<%= reviewCount %> review<%= reviewCount > 1 ? "s" : "" %>)</span>
                </div>
            <% } else { %>
                <p style="color:#888; margin-bottom:20px;">No reviews yet.</p>
            <% } %>

            <%
                List<Map<String, Object>> reviewList = (List<Map<String, Object>>) request.getAttribute("reviewList");
            %>
            <% if (reviewList != null) {
                for (Map<String, Object> rev : reviewList) {
                    int r = (Integer) rev.get("rating");
                    StringBuilder starsBuilder = new StringBuilder();
                    for (int i = 0; i < 5; i++) {
                        starsBuilder.append(i < r ? "★" : "☆");
                    }
            %>
                <div class="review-card">
                    <div class="stars"><%= starsBuilder.toString() %></div>
                    <div class="name"><%= rev.get("studentName") %></div>
                    <div class="comment"><%= rev.get("comment") %></div>
                </div>
            <%  }
            } %>

            <% if (Boolean.TRUE.equals(request.getAttribute("canReview"))) { %>
                <div class="review-form">
                    <h3 style="color:#0d3b4c; margin-bottom:12px;">Leave a Review</h3>
                    <form action="SubmitReviewServlet" method="post">
                        <input type="hidden" name="hostelId" value="<%= request.getAttribute("hostelId") %>">
                        <select name="rating" required>
                            <option value="">Rating</option>
                            <option value="5">★★★★★ (5)</option>
                            <option value="4">★★★★☆ (4)</option>
                            <option value="3">★★★☆☆ (3)</option>
                            <option value="2">★★☆☆☆ (2)</option>
                            <option value="1">★☆☆☆☆ (1)</option>
                        </select>
                        <textarea name="comment" rows="3" placeholder="Share your experience..." required></textarea>
                        <button type="submit">Submit Review</button>
                    </form>
                </div>
            <% } %>
        </div>

    </div>

    <script>
        function showPhoto(src, btn, category) {
            var mainPhoto = document.getElementById('mainPhoto');
            mainPhoto.src = src;
            mainPhoto.classList.remove('fit-cover', 'fit-contain');
            mainPhoto.classList.add(category === 'mess_menu' ? 'fit-contain' : 'fit-cover');
            document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
        }
    </script>

</body>
</html>