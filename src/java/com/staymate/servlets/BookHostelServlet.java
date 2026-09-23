package com.staymate.servlets;

import com.staymate.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/BookHostelServlet")
public class BookHostelServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Object studentIdObj = session.getAttribute("userId");

        if (studentIdObj == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        int studentId = (int) studentIdObj;

        int hostelId = Integer.parseInt(request.getParameter("hostelId"));
        String moveInDate = request.getParameter("moveInDate");
        int duration = Integer.parseInt(request.getParameter("duration"));
        int occupants = Integer.parseInt(request.getParameter("occupants"));

        String sql = "INSERT INTO bookings (student_id, hostel_id, move_in_date, duration_months, occupants, status) " +
                     "VALUES (?, ?, ?, ?, ?, 'Pending')";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, studentId);
            stmt.setInt(2, hostelId);
            stmt.setDate(3, Date.valueOf(moveInDate));
            stmt.setInt(4, duration);
            stmt.setInt(5, occupants);

            int rows = stmt.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("MyBookingsServlet?booked=true");
            } else {
                request.setAttribute("error", "Booking failed. Please try again.");
                request.getRequestDispatcher("bookHostel.jsp").forward(request, response);
            }

        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            try {
                request.getRequestDispatcher("bookHostel.jsp").forward(request, response);
            } catch (ServletException ex) {
                ex.printStackTrace();
            }
        }
    }
}