package com.tourist.delete;

import com.customer.*;
import java.sql.*;

public class DeleteService {
  public boolean deleteUser(String userId) throws DeleteException {
    // Corrected SQL query to use "hotel" database
    String SQL = "DELETE FROM hotel.user WHERE userId = ?";
    try (Connection c = DBConnect.getConnection();
         PreparedStatement ps = c.prepareStatement(SQL)) {
      ps.setString(1, userId);
      return ps.executeUpdate() > 0;
    } catch (SQLException e) {
      throw new DeleteException("Error deleting user");
    }
  }
}
