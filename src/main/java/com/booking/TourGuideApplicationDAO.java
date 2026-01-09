package com.booking;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.customer.DBConnect;

public class TourGuideApplicationDAO {
	private static final String INSERT_SQL = "INSERT INTO tour_guide_applications "
            + "(full_name, email, phone, languages_spoken, experience_level, specialties, about, resume_path) "
            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
	 public boolean saveApplication(TourGuideApplication application) {
	        try (Connection conn = DBConnect.getConnection();
	             PreparedStatement stmt = conn.prepareStatement(INSERT_SQL)) {

	            stmt.setString(1, application.getFullName());
	            stmt.setString(2, application.getEmail());
	            stmt.setString(3, application.getPhone());
	            stmt.setString(4, application.getLanguagesSpoken());
	            stmt.setString(5, application.getExperienceLevel());
	            stmt.setString(6, application.getSpecialties());
	            stmt.setString(7, application.getAbout());
	            stmt.setString(8, application.getResumePath());

	            int rowsInserted = stmt.executeUpdate();
	            return rowsInserted > 0;

	        } catch (SQLException e) {
	            e.printStackTrace();
	            return false;
	        }
	    }
    public String getResumePathById(int applicationId) throws Exception {
        String resumePath = null;
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnect.getConnection();
            if (conn == null) {
                System.out.println("WARNING: Database connection is null!");
                return null;
            }
            
            String sql = "SELECT resume_path FROM tour_guide_applications WHERE id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, applicationId);
            System.out.println("Executing query to get resume path for ID: " + applicationId);
            
            rs = stmt.executeQuery();
            if (rs.next()) {
                resumePath = rs.getString("resume_path");
                System.out.println("Found resume path: " + resumePath);
            } else {
                System.out.println("No resume found for application ID: " + applicationId);
            }
        } catch (Exception e) {
            System.out.println("Error in getResumePathById: " + e.getMessage());
            e.printStackTrace();
            throw e;
        } finally {
            if (rs != null) 
            	try {
            		rs.close(); 
            		} catch(Exception e) 
            { 
            			System.out.println("Error closing ResultSet: " + e.getMessage());
            }
            if (stmt != null)
            	try { 
            		stmt.close();
            		} catch(Exception e)
            { 
            			System.out.println("Error closing Statement: " + e.getMessage());
            }
            if (conn != null) 
            	try { 
            		conn.close(); 
            		} catch(Exception e) 
            {
            			System.out.println("Error closing Connection: " + e.getMessage()); 
            			}
        }
        return resumePath;
    }

    public boolean deleteApplicationById(int applicationId) throws Exception {
        Connection conn = null;
        PreparedStatement stmt = null;
        int rowsDeleted = 0;

        try {
            conn = DBConnect.getConnection();
            if (conn == null) {
                System.out.println("WARNING: Database connection is null in deleteApplicationById!");
                return false;
            }
            
            conn.setAutoCommit(true); // Ensure auto commit is on
            String sql = "DELETE FROM tour_guide_applications WHERE id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, applicationId);
            
            System.out.println("Executing DELETE query for application ID: " + applicationId);
            rowsDeleted = stmt.executeUpdate();
            System.out.println("DAO: Rows deleted = " + rowsDeleted);
        } catch (Exception e) {
            System.out.println("Error in deleteApplicationById: " + e.getMessage());
            e.printStackTrace();
            throw e;
        } finally {
            if (stmt != null) try {
            	stmt.close(); 
            	} catch(Exception e) 
            { System.out.println("Error closing Statement: " + e.getMessage()); 
            }
            if (conn != null) try {
            	conn.close(); 
            	} catch(Exception e) 
            { 
            		System.out.println("Error closing Connection: " + e.getMessage());
            }
        }
        return rowsDeleted > 0;
    }
}