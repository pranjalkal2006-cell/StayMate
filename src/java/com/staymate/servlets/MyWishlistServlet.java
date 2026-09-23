package com.staymate.servlets;

import com.staymate.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/MyWishlistServlet")
public class MyWishlistServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Object studentIdObj = session.getAttribute("userId");
        if (studentIdObj == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        int studentId = (int) studentIdObj;

        String sql = "SELECT h.* FROM hostels h " +
                     "JOIN wishlist w ON h.hostel_id = w.hostel_id " +
                     "WHERE w.student_id = ?";

        List<Map<String, Object>> hostelList = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> hostel = new HashMap<>();
                int hostelId = rs.getInt("hostel_id");
                hostel.put("hostelId", hostelId);
                hostel.put("name", rs.getString("name"));
                hostel.put("city", rs.getString("city"));
                hostel.put("rent", rs.getDouble("rent"));
                hostel.put("roomType", rs.getString("room_type"));
                hostel.put("availableSeats", rs.getInt("available_seats"));

                PreparedStatement imgStmt = conn.prepareStatement(
                    "SELECT image_path FROM hostel_images WHERE hostel_id = ? AND category = 'outside' LIMIT 1");
                imgStmt.setInt(1, hostelId);
                ResultSet imgRs = imgStmt.executeQuery();
                hostel.put("thumbnail", imgRs.next() ? imgRs.getString("image_path") : "images/site/no-image.jpg");

                hostelList.add(hostel);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        request.setAttribute("hostelList", hostelList);
        request.getRequestDispatcher("myWishlist.jsp").forward(request, response);
    }
}