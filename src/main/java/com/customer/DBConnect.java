package com.customer;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {
    private static String url = "jdbc:mysql://localhost:3306/hotel";  // Make sure the database name is correct
    private static String user = "root";  // Your DB username
    private static String pw = "1234";  // Your DB password

    private static Connection con;

    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.jdbc.Driver");  // Ensure this driver is available in your project
            con = DriverManager.getConnection(url, user, pw);
            System.out.println("Connection successful");  // Check if this prints in the console
        } catch (Exception e) {
            e.printStackTrace();  // Log the stack trace to help find the exact error
            System.out.println("Error in DB connection: " + e.getMessage());  // This will give the error message
        }
        return con;
    }
}
