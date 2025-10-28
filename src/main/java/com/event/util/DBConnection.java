package com.event.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    // IMPORTANT: Update these values with your database details
    private static final String DB_URL = "jdbc:mysql://localhost:3306/event_management_db?useSSL=false";
    private static final String DB_USER = "root"; // <-- Your MySQL username
    private static final String DB_PASSWORD = "sachin@8356"; // <-- Your MySQL password

    public static Connection getConnection() {
        Connection connection = null;
        try {
            // Load the MySQL JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Establish the connection
            connection = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        } catch (ClassNotFoundException | SQLException e) {
            System.err.println("Database Connection Error: " + e.getMessage());
            e.printStackTrace();
        }
        return connection;
    }
}
