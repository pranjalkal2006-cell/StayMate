package com.staymate.servlets;

import com.staymate.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ToggleWishlistServlet")
public class ToggleWishlistServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Object studentIdObj = session.getAttribute("userId");
        if (studentIdObj == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        int studentId = (int) studentIdObj;
        int hostelId = Integer.parseInt(request.getParameter("hostelId"));

        try (Connection conn = DBConnection.getConnection()) {

            PreparedStatement checkStmt = conn.prepareStatement(
                "SELECT wishlist_id FROM wishlist WHERE student_id = ? AND hostel_id = ?");
            checkStmt.setInt(1, studentId);
            checkStmt.setInt(2, hostelId);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {
                // Already saved, remove it
                PreparedStatement delStmt = conn.prepareStatement(
                    "DELETE FROM wishlist WHERE wishlist_id = ?");
                delStmt.setInt(1, rs.getInt("wishlist_id"));
                delStmt.executeUpdate();
            } else {
                // Not saved yet, add it
                PreparedStatement insStmt = conn.prepareStatement(
                    "INSERT INTO wishlist (student_id, hostel_id) VALUES (?, ?)");
                insStmt.setInt(1, studentId);
                insStmt.setInt(2, hostelId);
                insStmt.executeUpdate();
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        response.sendRedirect("HostelDetailsServlet?id=" + hostelId);
    }
}s