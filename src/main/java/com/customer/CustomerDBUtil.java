package com.customer;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class CustomerDBUtil {
    
    private static boolean isSuccess;
    
    // Secure version of validate method using PreparedStatement
    public static boolean validate(String username, String password) {
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        boolean isSuccess = false;
        
        try {
            con = DBConnect.getConnection();
            String sql = "SELECT * FROM customer WHERE username=? AND password=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                isSuccess = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Close resources
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        return isSuccess;
    }
    
    // Secure version of getCustomer method using PreparedStatement
    public static List<Customer> getCustomer(String userName) {
        ArrayList<Customer> customer = new ArrayList<>();
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            con = DBConnect.getConnection();
            String sql = "SELECT * FROM customer WHERE username=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, userName);
            rs = pstmt.executeQuery();
            
            while (rs.next()) {
                int id = rs.getInt(1);
                String name = rs.getString(2);
                String email = rs.getString(3);
                String phone = rs.getString(4);
                String username = rs.getString(5);
                String password = rs.getString(6);
                
                Customer cus = new Customer(id, name, email, phone, username, password);
                customer.add(cus);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Close resources
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        return customer;    
    }
    
    // Secure version of insertcustomer method using PreparedStatement
    public static boolean insertcustomer(String name, String email, String phone, String userName, String password) {
        boolean isSuccess = false;
        Connection con = null;
        PreparedStatement pstmt = null;
        
        try {
            con = DBConnect.getConnection();
            String sql = "INSERT INTO customer VALUES (0, ?, ?, ?, ?, ?)";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, email);
            pstmt.setString(3, phone);
            pstmt.setString(4, userName);
            pstmt.setString(5, password);
            
            int rs = pstmt.executeUpdate();
            
            if (rs > 0) {
                isSuccess = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Close resources
            try {
                if (pstmt != null) pstmt.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        return isSuccess;
    }
    
    // Secure version of updatecustomer method using PreparedStatement
    public static boolean updatecustomer(String id, String name, String email, String phone, String username) {
        Connection con = null;
        PreparedStatement pstmt = null;
        boolean isSuccess = false;
        
        try {
            con = DBConnect.getConnection();
            String sql = "UPDATE customer SET name=?, email=?, phone=?, username=? WHERE id=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, email);
            pstmt.setString(3, phone);
            pstmt.setString(4, username);
            pstmt.setString(5, id);
            
            int rs = pstmt.executeUpdate();
            
            if (rs > 0) {
                isSuccess = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Close resources
            try {
                if (pstmt != null) pstmt.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        return isSuccess;
    }
    
    // Secure version of getCustomerDetails method using PreparedStatement
    public static List<Customer> getCustomerDetails(String Id) {
        int convertedid = Integer.parseInt(Id);
        ArrayList<Customer> cus = new ArrayList<>();
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            con = DBConnect.getConnection();
            String sql = "SELECT * FROM customer WHERE id=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, convertedid);
            rs = pstmt.executeQuery();
            
            while (rs.next()) {
                int id = rs.getInt(1);
                String name = rs.getString(2);
                String email = rs.getString(3);
                String phone = rs.getString(4);
                String uname = rs.getString(5);
                String password = rs.getString(6);
                
                Customer c = new Customer(id, name, email, phone, uname, password);
                cus.add(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Close resources
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        return cus;
    }
    
    // Secure version of deleteCustomer method using PreparedStatement
    public static boolean deleteCustomer(String id) {
        int convertedid = Integer.parseInt(id);
        Connection con = null;
        PreparedStatement pstmt = null;
        boolean isSuccess = false;
        
        try {
            con = DBConnect.getConnection();
            String sql = "DELETE FROM customer WHERE id=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, convertedid);
            
            int r = pstmt.executeUpdate();
            
            if (r > 0) {
                isSuccess = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Close resources
            try {
                if (pstmt != null) pstmt.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        return isSuccess;
    }
    
    // Method to get customer by ID
    public static Customer getCustomerById(int customerId) throws Exception {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        Customer customer = null;
        
        try {
            // Get database connection
            conn = DBConnect.getConnection();
            
            // SQL query to fetch the customer by ID
            String sql = "SELECT * FROM customer WHERE id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, customerId);
            
            // Execute query
            rs = stmt.executeQuery();
            
            // Process the result set
            if (rs.next()) {
                String name = rs.getString("name");
                String email = rs.getString("email");
                String phone = rs.getString("phone");
                String username = rs.getString("username");
                String password = rs.getString("password");
                
                // Create a new Customer object with the fetched data
                customer = new Customer(customerId, name, email, phone, username, password);
            }
            
            return customer;
        } finally {
            // Close all database resources
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        }
    }
    
    // Method to update customer details
    public static boolean updateCustomer(int id, String name, String email, String phone, String username, String password) throws Exception {
        Connection conn = null;
        PreparedStatement stmt = null;
        boolean isSuccess = false;
        
        try {
            // Get database connection
            conn = DBConnect.getConnection();
            
            // SQL query to update customer
            String sql = "UPDATE customer SET name=?, email=?, phone=?, username=?, password=? WHERE id=?";
            stmt = conn.prepareStatement(sql);
            
            // Set parameters
            stmt.setString(1, name);
            stmt.setString(2, email);
            stmt.setString(3, phone);
            stmt.setString(4, username);
            stmt.setString(5, password);
            stmt.setInt(6, id);
            
            // Execute update
            int rowsAffected = stmt.executeUpdate();
            
            // Check if update was successful
            if (rowsAffected > 0) {
                isSuccess = true;
            }
            
            return isSuccess;
        } finally {
            // Close all database resources
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        }
    }
    
    // Method to update customer details (without changing password)
    public static boolean updateCustomerNoPassword(int id, String name, String email, String phone, String username) throws Exception {
        Connection conn = null;
        PreparedStatement stmt = null;
        boolean isSuccess = false;
        
        try {
            // Get database connection
            conn = DBConnect.getConnection();
            
            // SQL query to update customer without changing password
            String sql = "UPDATE customer SET name=?, email=?, phone=?, username=? WHERE id=?";
            stmt = conn.prepareStatement(sql);
            
            // Set parameters
            stmt.setString(1, name);
            stmt.setString(2, email);
            stmt.setString(3, phone);
            stmt.setString(4, username);
            stmt.setInt(5, id);
            
            // Execute update
            int rowsAffected = stmt.executeUpdate();
            
            // Check if update was successful
            if (rowsAffected > 0) {
                isSuccess = true;
            }
            
            return isSuccess;
        } finally {
            // Close all database resources
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        }
    }
    
    // Get all customers method
    public static List<Customer> getAllCustomers() throws Exception {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<Customer> customers = new ArrayList<>();
        
        try {
            conn = DBConnect.getConnection();
            String sql = "SELECT * FROM customer";
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();
            
            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String email = rs.getString("email");
                String phone = rs.getString("phone");
                String username = rs.getString("username");
                String password = rs.getString("password");
                
                Customer customer = new Customer(id, name, email, phone, username, password);
                customers.add(customer);
            }
            
            return customers;
        } finally {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        }
    }
}