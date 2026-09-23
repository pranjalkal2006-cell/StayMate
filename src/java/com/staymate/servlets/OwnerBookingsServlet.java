package com.staymate.servlets;

import com.staymate.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/OwnerBookingsServlet")
public class OwnerBookingsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Object ownerIdObj = session.getAttribute("userId");
        if (ownerIdObj == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        int ownerId = (int) ownerIdObj;

        String sql = "SELECT b.*, h.name AS hostel_name, u.name AS student_name, u.contact AS student_contact " +
                     "FROM bookings b " +
                     "JOIN hostels h ON b.hostel_id = h.hostel_id " +
                     "JOIN users u ON b.student_id = u.user_id " +
                     "WHERE h.owner_id = ? ORDER BY b.created_at DESC";

        List<Map<String, Object>> bookings = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, ownerId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> b = new HashMap<>();
                b.put("bookingId", rs.getInt("booking_id"));
                b.put("hostelName", rs.getString("hostel_name"));
                b.put("studentName", rs.getString("student_name"));
                b.put("studentContact", rs.getString("student_contact"));
                b.put("moveInDate", rs.getDate("move_in_date"));
                b.put("duration", rs.getInt("duration_months"));
                b.put("occupants", rs.getInt("occupants"));
                b.put("status", rs.getString("status"));
                bookings.add(b);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("ownerBookings.jsp").forward(request, response);
    }
}