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

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Object ownerIdObj = session.getAttribute("userId");

        if (ownerIdObj == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        int ownerId = (int) ownerIdObj;

        String name = request.getParameter("name");
        String city = request.getParameter("city");
        String address = request.getParameter("address");
        String rent = request.getParameter("rent");
        String roomType = request.getParameter("roomType");
        String totalSeats = request.getParameter("totalSeats");
        String description = request.getParameter("description");

        String insertHostelSql = "INSERT INTO hostels (owner_id, name, city, address, rent, room_type, description, total_seats, available_seats, status) " +
                                  "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'Available')";

        try (Connection conn = DBConnection.getConnection()) {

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

            int rows = stmt.executeUpdate();

            if (rows > 0) {
                ResultSet keys = stmt.getGeneratedKeys();
                int hostelId = 0;
                if (keys.next()) {
                    hostelId = keys.getInt(1);
                }

                // Create a folder for this hostel's images
                String uploadPath = getServletContext().getRealPath("/images/hostels/hostel" + hostelId);
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }

                // Map each form field to its category
                String[][] photoFields = {
                    {"outsidePhoto", "outside"},
                    {"insidePhoto", "inside"},
                    {"messPhoto", "mess"},
                    {"messMenuPhoto", "mess_menu"},
                    {"libraryPhoto", "library"},
                    {"timespendPhoto", "timespend"},
                    {"washroomPhoto", "washroom"}
                };

                String insertImageSql = "INSERT INTO hostel_images (hostel_id, image_path, category) VALUES (?, ?, ?)";
                PreparedStatement imgStmt = conn.prepareStatement(insertImageSql);

                for (String[] field : photoFields) {
                    Part part = request.getPart(field[0]);
                    if (part != null && part.getSize() > 0) {
                        String fileName = field[1] + getFileExtension(part.getSubmittedFileName());
                        File targetFile = new File(uploadPath, fileName);

                        try (java.io.InputStream input = part.getInputStream();
                            java.io.FileOutputStream output = new java.io.FileOutputStream(targetFile)) {
                            byte[] buffer = new byte[4096];
                            int bytesRead;
                            while ((bytesRead = input.read(buffer)) != -1) {
                                output.write(bytesRead == buffer.length ? buffer : java.util.Arrays.copyOf(buffer, bytesRead));
                            }
                        }   

                        String dbPath = "images/hostels/hostel" + hostelId + "/" + fileName;

                        imgStmt.setInt(1, hostelId);
                        imgStmt.setString(2, dbPath);
                        imgStmt.setString(3, field[1]);
                        imgStmt.executeUpdate();
    }
}

                response.sendRedirect("ownerDashboard.jsp?added=true");

            } else {
                request.setAttribute("error", "Failed to add hostel. Please try again.");
                request.getRequestDispatcher("addHostel.jsp").forward(request, response);
            }

        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            try {
                request.getRequestDispatcher("addHostel.jsp").forward(request, response);
            } catch (ServletException ex) {
                ex.printStackTrace();
            }
        }
    }

    private String getFileExtension(String fileName) {
        if (fileName == null || !fileName.contains(".")) return ".jpg";
        return fileName.substring(fileName.lastIndexOf("."));
    }
}