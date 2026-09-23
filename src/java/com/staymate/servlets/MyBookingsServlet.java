package com.staymate.servlets;

import com.staymate.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/MyBookingsServlet")
public class MyBookingsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Object studentIdObj = session.getAttribute("userId");
        if (studentIdObj == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        int studentId = (int) studentIdObj;

        String sql = "SELECT b.*, h.name AS hostel_name FROM bookings b " +
                     "JOIN hostels h ON b.hostel_id = h.hostel_id " +
                     "WHERE b.student_id = ? ORDER BY b.created_at DESC";

        List<Map<String, Object>> bookings = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> b = new HashMap<>();
                b.put("hostelName", rs.getString("hostel_name"));
                b.put("bookingId", rs.getInt("booking_id"));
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
        request.getRequestDispatcher("myBookings.jsp").forward(request, response);
    }
}