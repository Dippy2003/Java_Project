package com.staff;



import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.customer.DBConnect;

public class CustomerDBUtil {
    private static Connection con = null;

    // Method to fetch all customers from the database
    public static List<Customer> getAllCustomers() {
        List<Customer> customers = new ArrayList<>();

        try {
            // Establish connection to the database
            con = DBConnect.getConnection();

            // Create SQL query to fetch all customers
            String sql = "SELECT * FROM customer";

            // Execute query
            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery(sql);

            // Iterate through the result set and populate the list
            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String email = rs.getString("email");
                String phone = rs.getString("phone");
                String username = rs.getString("username");
                String password = rs.getString("password");

                // Create a Customer object and add it to the list
                Customer customer = new Customer(id, name, email, phone, username, password);
                customers.add(customer);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Close resources
            try {
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        return customers;
    }
}
