package com.staymate.servlets;

import com.staymate.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/BrowseHostelsServlet")
public class BrowseHostelsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String city = request.getParameter("city");
        String minRent = request.getParameter("minRent");
        String maxRent = request.getParameter("maxRent");
        String roomType = request.getParameter("roomType");

        StringBuilder sql = new StringBuilder("SELECT * FROM hostels WHERE status = 'Available'");
        List<Object> params = new ArrayList<>();

        if (city != null && !city.trim().isEmpty()) {
            sql.append(" AND city LIKE ?");
            params.add("%" + city.trim() + "%");
        }
        if (minRent != null && !minRent.trim().isEmpty()) {
            sql.append(" AND rent >= ?");
            params.add(Double.parseDouble(minRent));
        }
        if (maxRent != null && !maxRent.trim().isEmpty()) {
            sql.append(" AND rent <= ?");
            params.add(Double.parseDouble(maxRent));
        }
        if (roomType != null && !roomType.trim().isEmpty()) {
            sql.append(" AND room_type = ?");
            params.add(roomType);
        }

        List<java.util.Map<String, Object>> hostelList = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                stmt.setObject(i + 1, params.get(i));
            }

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                java.util.Map<String, Object> hostel = new java.util.HashMap<>();
                int hostelId = rs.getInt("hostel_id");
                hostel.put("hostelId", hostelId);
                hostel.put("name", rs.getString("name"));
                hostel.put("city", rs.getString("city"));
                hostel.put("rent", rs.getDouble("rent"));
                hostel.put("roomType", rs.getString("room_type"));
                hostel.put("availableSeats", rs.getInt("available_seats"));

                String imgSql = "SELECT image_path FROM hostel_images WHERE hostel_id = ? AND category = 'outside' LIMIT 1";
                PreparedStatement imgStmt = conn.prepareStatement(imgSql);
                imgStmt.setInt(1, hostelId);
                ResultSet imgRs = imgStmt.executeQuery();
                if (imgRs.next()) {
                    hostel.put("thumbnail", imgRs.getString("image_path"));
                } else {
                    hostel.put("thumbnail", "images/site/no-image.jpg");
                }

                hostelList.add(hostel);
            }

        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
        }

        request.setAttribute("hostelList", hostelList);
        request.getRequestDispatcher("browseHostels.jsp").forward(request, response);
    }
}