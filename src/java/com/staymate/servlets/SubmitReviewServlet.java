package com.staymate.servlets;

import com.staymate.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SubmitReviewServlet")
public class SubmitReviewServlet extends HttpServlet {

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
        int rating = Integer.parseInt(request.getParameter("rating"));
        String comment = request.getParameter("comment");

        String sql = "INSERT INTO reviews (hostel_id, student_id, rating, comment) VALUES (?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, hostelId);
            stmt.setInt(2, studentId);
            stmt.setInt(3, rating);
            stmt.setString(4, comment);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        response.sendRedirect("HostelDetailsServlet?id=" + hostelId);
    }
}