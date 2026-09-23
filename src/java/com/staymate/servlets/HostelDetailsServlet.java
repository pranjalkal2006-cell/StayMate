package com.staymate.servlets;
import com.staymate.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;
import java.util.List;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/HostelDetailsServlet")
public class HostelDetailsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int hostelId = Integer.parseInt(request.getParameter("id"));
        try (Connection conn = DBConnection.getConnection()) {
            // Fetch hostel details
            PreparedStatement stmt = conn.prepareStatement("SELECT * FROM hostels WHERE hostel_id = ?");
            stmt.setInt(1, hostelId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                request.setAttribute("hostelId", hostelId);
                request.setAttribute("name", rs.getString("name"));
                request.setAttribute("city", rs.getString("city"));
                request.setAttribute("address", rs.getString("address"));
                request.setAttribute("rent", rs.getDouble("rent"));
                request.setAttribute("roomType", rs.getString("room_type"));
                request.setAttribute("description", rs.getString("description"));
                request.setAttribute("availableSeats", rs.getInt("available_seats"));
            }
            // Fetch all photos, grouped by category
            PreparedStatement imgStmt = conn.prepareStatement("SELECT category, image_path FROM hostel_images WHERE hostel_id = ?");
            imgStmt.setInt(1, hostelId);
            ResultSet imgRs = imgStmt.executeQuery();
            Map<String, String> photoMap = new HashMap<>();
            while (imgRs.next()) {
                photoMap.put(imgRs.getString("category"), imgRs.getString("image_path"));
            }
            request.setAttribute("photoMap", photoMap);

            // Check if this student has wishlisted this hostel
            Object studentIdObj = request.getSession().getAttribute("userId");
            if (studentIdObj != null) {
                PreparedStatement wishStmt = conn.prepareStatement(
                    "SELECT wishlist_id FROM wishlist WHERE student_id = ? AND hostel_id = ?");
                wishStmt.setInt(1, (int) studentIdObj);
                wishStmt.setInt(2, hostelId);
                ResultSet wishRs = wishStmt.executeQuery();
                request.setAttribute("isWishlisted", wishRs.next());
            }
            // Fetch reviews for this hostel
List<Map<String, Object>> reviewList = new ArrayList<>();
PreparedStatement revStmt = conn.prepareStatement(
    "SELECT r.rating, r.comment, u.name AS student_name FROM reviews r " +
    "JOIN users u ON r.student_id = u.user_id WHERE r.hostel_id = ? ORDER BY r.review_id DESC");
revStmt.setInt(1, hostelId);
ResultSet revRs = revStmt.executeQuery();
double totalRating = 0;
int count = 0;
while (revRs.next()) {
    Map<String, Object> rev = new HashMap<>();
    rev.put("rating", revRs.getInt("rating"));
    rev.put("comment", revRs.getString("comment"));
    rev.put("studentName", revRs.getString("student_name"));
    reviewList.add(rev);
    totalRating += revRs.getInt("rating");
    count++;
}
request.setAttribute("reviewList", reviewList);
request.setAttribute("avgRating", count > 0 ? Math.round((totalRating / count) * 10) / 10.0 : 0);
request.setAttribute("reviewCount", count);

// Check if this student can review (has a Confirmed booking, hasn't reviewed yet)
if (studentIdObj != null) {
    PreparedStatement eligStmt = conn.prepareStatement(
        "SELECT COUNT(*) FROM bookings WHERE student_id = ? AND hostel_id = ? AND status = 'Confirmed'");
    eligStmt.setInt(1, (int) studentIdObj);
    eligStmt.setInt(2, hostelId);
    ResultSet eligRs = eligStmt.executeQuery();
    boolean hasConfirmedBooking = eligRs.next() && eligRs.getInt(1) > 0;

    PreparedStatement alreadyStmt = conn.prepareStatement(
        "SELECT COUNT(*) FROM reviews WHERE student_id = ? AND hostel_id = ?");
    alreadyStmt.setInt(1, (int) studentIdObj);
    alreadyStmt.setInt(2, hostelId);
    ResultSet alreadyRs = alreadyStmt.executeQuery();
    boolean alreadyReviewed = alreadyRs.next() && alreadyRs.getInt(1) > 0;

    request.setAttribute("canReview", hasConfirmedBooking && !alreadyReviewed);
}

        } catch (SQLException e) {
            e.printStackTrace();
        }
        request.getRequestDispatcher("hostelDetails.jsp").forward(request, response);
    }
}