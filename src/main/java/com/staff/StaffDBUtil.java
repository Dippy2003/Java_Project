package com.staff;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.customer.DBConnect;

public class StaffDBUtil {
	private static boolean isSuccess;
	private static Connection con=null;
	private static Statement stmt=null;
	private static ResultSet rs =null;
	
	public static boolean validate(String username, String password)
	{
		
		try
		{
			 con = DBConnect.getConnection();
			 stmt = con.createStatement();
		 String sql ="SELECT * from staff where Name='"+username+"'and password='"+password+"'";
			 
			 rs=stmt.executeQuery(sql);
			
			 if(rs.next())
			 {
				 isSuccess=true;
			 }
			 else
			 {
				 isSuccess=false;
			 }
			 
		}catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	public static Staff getStaffByUsername(String username) {
	    Staff staff = null;
	    Connection con = null;
	    PreparedStatement stmt = null;
	    ResultSet rs = null;

	    try {
	        con = DBConnect.getConnection();
	        String sql = "SELECT * FROM staff WHERE LOWER(Name) = ?";
	        stmt = con.prepareStatement(sql);
	        stmt.setString(1, username.toLowerCase());
	        rs = stmt.executeQuery();

	        if (rs.next()) {
	            // Create a Staff object and set its properties
	            staff = new Staff(
	                rs.getInt("StaffID"),
	                rs.getString("Name"),
	                rs.getString("Position"),
	                rs.getString("Email"),
	                rs.getString("Phone"),
	                rs.getString("HireDate"),
	                rs.getDouble("Salary")
	            );
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    } finally {
	        try {
	            if (rs != null) rs.close();
	            if (stmt != null) stmt.close();
	            if (con != null) con.close();
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	    }

	    return staff;
	}

	
	public static List<Staff> getStaff(String username)
	{
		ArrayList<Staff> staff =new ArrayList<Staff>();
		
		try {
			
			con=DBConnect.getConnection();
			stmt=con.createStatement();
			String sql="SELECT * from staff Name ='"+username+"'";
			
			rs=stmt.executeQuery(sql);
			
			while(rs.next())
			{
				int staffid=rs.getInt(1);
				String name= rs.getNString(2);
				String Pos=rs.getNString(3);
				String Email=rs.getNString(4);
				String phone =rs.getNString(5);
				
				Staff staf =new Staff(staffid, name, Pos, Email, phone);
				staff.add(staf);
			
			}
			
		}catch (Exception e)
		{
			e.printStackTrace();
		}
		
		
		
		return staff;
	}
	
    public static List<Staff> getAllStaff() {
        List<Staff> staffList = new ArrayList<>();
        
        try (Connection con = DBConnect.getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery("SELECT * FROM staff")) {
            
            while (rs.next()) {
                staffList.add(new Staff(
                    rs.getInt("StaffID"),
                    rs.getString("Name"),
                    rs.getString("Position"),
                    rs.getString("Email"),
                    rs.getString("Phone"),
                    rs.getString("HireDate"),
                    rs.getDouble("Salary")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return staffList;
    }

    public static boolean deleteStaff(int staffId) {
        try (Connection con = DBConnect.getConnection();
             PreparedStatement stmt = con.prepareStatement("DELETE FROM staff WHERE StaffID = ?")) {
            
            stmt.setInt(1, staffId);
            return stmt.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public static Staff getStaffById(int staffId) {
        Staff staff = null;
        try (Connection con = DBConnect.getConnection();
             PreparedStatement stmt = con.prepareStatement("SELECT * FROM staff WHERE StaffID = ?")) {
            
            stmt.setInt(1, staffId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                staff = new Staff(
                    rs.getInt("StaffID"),
                    rs.getString("Name"),
                    rs.getString("Position"),
                    rs.getString("Email"),
                    rs.getString("Phone"),
                    rs.getString("HireDate"),
                    rs.getDouble("Salary")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return staff;
    }

    public static boolean updateStaff(Staff staff) throws StaffUpdateException {
        try (Connection con = DBConnect.getConnection();
             PreparedStatement stmt = con.prepareStatement(
                 "UPDATE staff SET Name=?, Position=?, Email=?, Phone=?, HireDate=?, Salary=? WHERE StaffID=?")) {

            stmt.setString(1, staff.getName());
            stmt.setString(2, staff.getPosition());
            stmt.setString(3, staff.getEmail());
            stmt.setString(4, staff.getPhone());
            stmt.setString(5, staff.getHireDate());
            stmt.setDouble(6, staff.getSalary());
            stmt.setInt(7, staff.getStaffId());

            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            // Wrap the exception in your custom exception and throw it upwards
            throw new StaffUpdateException("Failed to update staff with ID: " + staff.getStaffId(), e);
        }
    }
    public static boolean addStaff(Staff staff) {
        boolean isAdded = false;
        String sql = "INSERT INTO staff (Name, Position, Email, Phone, HireDate, Salary, Password) VALUES (?,?,?,?,?,?,?)";

        try (Connection con = DBConnect.getConnection();
             PreparedStatement stmt = con.prepareStatement(sql)) {
            
            stmt.setString(1, staff.getName());
            stmt.setString(2, staff.getPosition());
            stmt.setString(3, staff.getEmail());
            stmt.setString(4, staff.getPhone());
            stmt.setString(5, staff.getHireDate());
            stmt.setDouble(6, staff.getSalary());
            stmt.setString(7, staff.getPassword()); 

             int rows = stmt.executeUpdate();
            isAdded = (rows > 0);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return isAdded;
    }

    
	
	
}
