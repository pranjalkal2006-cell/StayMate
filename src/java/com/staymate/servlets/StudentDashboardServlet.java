package com.staymate.servlets;

import com.staymate.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/StudentDashboardServlet")
public class StudentDashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Object studentIdObj = session.getAttribute("userId");
        if (studentIdObj == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        int studentId = (int) studentIdObj;

        int updateCount = 0;
        String sql = "SELECT COUNT(*) FROM bookings WHERE student_id = ? AND status IN ('Confirmed', 'Rejected')";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                updateCount = rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        request.setAttribute("updateCount", updateCount);
        request.getRequestDispatcher("studentDashboard.jsp").forward(request, response);
    }
}