package com.oceanview.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    // 1. Static instance (The Singleton)
    private static DBConnection instance;
    private Connection connection;

    // Database Config (Change these to match your local MySQL setup)
    private final String URL = "jdbc:mysql://localhost:3306/oceanview_db";
    private final String USER = "root"; 
    private final String PASSWORD = "root";

    // 2. Private Constructor (Prevents instantiation)
    private DBConnection() {
        try {
            // Load the driver for Web Apps
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
            System.err.println("MySQL Driver not found! " + e.getMessage());
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("Database Connection Failed! " + e.getMessage());
            e.printStackTrace();
        }
    }

    // 3. Global Access Point
    public static DBConnection getInstance() {
        if (instance == null) {
            instance = new DBConnection();
        } else {
            try {
                if (instance.getConnection() == null || instance.getConnection().isClosed()) {
                    instance = new DBConnection();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return instance;
    }

    public Connection getConnection() {
        return connection;
    }
}