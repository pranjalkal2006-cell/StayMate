package com.staymate.servlets;

import com.staymate.util.DBConnection;
import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/DeleteHostelServlet")
public class DeleteHostelServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Object ownerIdObj = session.getAttribute("userId");
        if (ownerIdObj == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        int ownerId = Integer.parseInt(ownerIdObj.toString());

        int hostelId;
        try {
            hostelId = Integer.parseInt(request.getParameter("hostelId"));
        } catch (NumberFormatException e) {
            response.sendRedirect("ownerDashboard.jsp?deleteError=true");
            return;
        }

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // Only the owner of this hostel may delete it
            PreparedStatement check = conn.prepareStatement(
                    "SELECT hostel_id FROM hostels WHERE hostel_id = ? AND owner_id = ?");
            check.setInt(1, hostelId);
            check.setInt(2, ownerId);
            if (!check.executeQuery().next()) {
                conn.rollback();
                response.sendRedirect("ownerDashboard.jsp?deleteError=true");
                return;
            }

            // Delete child rows first, then the hostel
            String[] childTables = {"bookings", "wishlist", "reviews", "hostel_facilities", "hostel_images"};
            for (String table : childTables) {
                PreparedStatement ps = conn.prepareStatement("DELETE FROM " + table + " WHERE hostel_id = ?");
                ps.setInt(1, hostelId);
                ps.executeUpdate();
            }

            PreparedStatement del = conn.prepareStatement(
                    "DELETE FROM hostels WHERE hostel_id = ? AND owner_id = ?");
            del.setInt(1, hostelId);
            del.setInt(2, ownerId);
            del.executeUpdate();

            conn.commit();

            // Remove the photo folder from the server's copy
            String basePath = getServletContext().getRealPath("/images/hostels");
            if (basePath != null) {
                deleteFolder(new File(basePath, "hostel" + hostelId));
            }

            response.sendRedirect("ownerDashboard.jsp?deleted=true");

        } catch (SQLException e) {
            e.printStackTrace();
            try {
                if (conn != null) {
                    conn.rollback();
                }
            } catch (SQLException ignore) {
            }
            response.sendRedirect("ownerDashboard.jsp?deleteError=true");
        } finally {
            try {
                if (conn != null) {
                    conn.close();
                }
            } catch (SQLException ignore) {
            }
        }
    }

    private void deleteFolder(File folder) {
        if (folder == null || !folder.exists()) {
            return;
        }
        File[] files = folder.listFiles();
        if (files != null) {
            for (File f : files) {
                if (f.isDirectory()) {
                    deleteFolder(f);
                } else {
                    f.delete();
                }
            }
        }
        folder.delete();
    }
}