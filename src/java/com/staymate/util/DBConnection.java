package com.staymate.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static String env(String key, String fallback) {
        String value = System.getenv(key);
        return (value == null || value.isEmpty()) ? fallback : value;
    }

    private static void loadDriver() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");      // newer connector (8.x)
        } catch (ClassNotFoundException e) {
            try {
                Class.forName("com.mysql.jdbc.Driver");     // older connector (5.1.x)
            } catch (ClassNotFoundException ex) {
                throw new SQLException("MySQL JDBC Driver not found.", ex);
            }
        }
    }

    public static Connection getConnection() throws SQLException {
        loadDriver();

        String host = System.getenv("DB_HOST");
        String url;
        String user;
        String password;

        if (host != null && !host.isEmpty()) {
            // Online server (Render): login comes from settings
            String port = env("DB_PORT", "4000");
            String name = env("DB_NAME", "staymate_db");
            url = "jdbc:mysql://" + host + ":" + port + "/" + name
                    + "?sslMode=REQUIRED&serverTimezone=UTC";
            user = System.getenv("DB_USER");
            password = System.getenv("DB_PASSWORD");
        } else {
            // Your laptop (XAMPP)
            url = "jdbc:mysql://localhost:3306/staymate_db?useSSL=false&serverTimezone=UTC";
            user = "root";
            password = "";
        }

        return DriverManager.getConnection(url, user, password);
    }

    public static void main(String[] args) {
        try (Connection conn = getConnection()) {
            if (conn != null) {
                System.out.println("Database connected successfully!");
            }
        } catch (SQLException e) {
            System.out.println("Connection failed: " + e.getMessage());
        }
    }
}