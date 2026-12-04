package com.staymate.servlets;

import com.staymate.util.DBConnection;
import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@WebServlet("/AddHostelServlet")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024) // 5MB per file limit
public class AddHostelServlet extends HttpServlet {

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

        String name = request.getParameter("name");
        String city = request.getParameter("city");
        String address = request.getParameter("address");
        String rent = request.getParameter("rent");
        String roomType = request.getParameter("roomType");
        String totalSeats = request.getParameter("totalSeats");
        String description = request.getParameter("description");

        String insertHostelSql = "INSERT INTO hostels (owner_id, name, city, address, rent, room_type, description, total_seats, available_seats, status) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'Available')";

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // all-or-nothing save

            PreparedStatement stmt = conn.prepareStatement(insertHostelSql, PreparedStatement.RETURN_GENERATED_KEYS);
            stmt.setInt(1, ownerId);
            stmt.setString(2, name);
            stmt.setString(3, city);
            stmt.setString(4, address);
            stmt.setDouble(5, Double.parseDouble(rent));
            stmt.setString(6, roomType);
            stmt.setString(7, description);
            stmt.setInt(8, Integer.parseInt(totalSeats));
            stmt.setInt(9, Integer.parseInt(totalSeats));
            stmt.executeUpdate();

            ResultSet keys = stmt.getGeneratedKeys();
            if (!keys.next()) {
                throw new SQLException("Could not get the new hostel id");
            }
            int hostelId = keys.getInt(1);

            // Ask for a folder that already exists, then add the new hostel folder to it
            String basePath = getServletContext().getRealPath("/images/hostels");
            if (basePath == null) {
                basePath = getServletContext().getRealPath("/");
                if (basePath != null) {
                    basePath = basePath + File.separator + "images" + File.separator + "hostels";
                }
            }
            if (basePath == null) {
                throw new IOException("Server could not find the web folder (getRealPath returned null)");
            }

            File uploadDir = new File(basePath, "hostel" + hostelId);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            String[][] photoFields = {
                {"outsidePhoto", "outside"},
                {"insidePhoto", "inside"},
                {"messPhoto", "mess"},
                {"messMenuPhoto", "mess_menu"},
                {"libraryPhoto", "library"},
                {"timespendPhoto", "timespend"},
                {"washroomPhoto", "washroom"}
            };

            PreparedStatement imgStmt = conn.prepareStatement(
                    "INSERT INTO hostel_images (hostel_id, image_path, category) VALUES (?, ?, ?)");

            for (String[] field : photoFields) {
                Part part = request.getPart(field[0]);
                if (part != null && part.getSize() > 0) {
                    String fileName = field[1] + getFileExtension(part.getSubmittedFileName());
                    File targetFile = new File(uploadDir, fileName);

                    try (java.io.InputStream input = part.getInputStream();
                         java.io.FileOutputStream output = new java.io.FileOutputStream(targetFile)) {
                        byte[] buffer = new byte[4096];
                        int bytesRead;
                        while ((bytesRead = input.read(buffer)) != -1) {
                            output.write(buffer, 0, bytesRead);
                        }
                    }

                    imgStmt.setInt(1, hostelId);
                    imgStmt.setString(2, "images/hostels/hostel" + hostelId + "/" + fileName);
                    imgStmt.setString(3, field[1]);
                    imgStmt.executeUpdate();
                }
            }

            conn.commit(); // only now is the hostel really saved
            response.sendRedirect("ownerDashboard.jsp?added=true");

        } catch (Exception e) {
            e.printStackTrace();
            try {
                if (conn != null) {
                    conn.rollback();
                }
            } catch (SQLException ignore) {
            }
            request.setAttribute("error", "Error: " + e);
            request.getRequestDispatcher("addHostel.jsp").forward(request, response);
        } finally {
            try {
                if (conn != null) {
                    conn.close();
                }
            } catch (SQLException ignore) {
            }
        }
    }

    private String getFileExtension(String fileName) {
        if (fileName == null || !fileName.contains(".")) {
            return ".jpg";
        }
        return fileName.substring(fileName.lastIndexOf("."));
    }
}