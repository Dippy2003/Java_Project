package com.tourist.update;

import com.customer.*;
import com.tourist.User;
import java.sql.*;

public class UserUpdateService {
  // Corrected SQL queries with the database name "hotel"
  private static final String SELECT_SQL =
    "SELECT displayName, email, phoneNumber, password FROM hotel.user WHERE userId = ?";
  private static final String UPDATE_SQL =
    "UPDATE hotel.user SET displayName=?, password=?, email=?, phoneNumber=? WHERE userId=?";

  public User getUser(String userId) throws UserUpdateException {
    try (Connection c = DBConnect.getConnection();
         PreparedStatement ps = c.prepareStatement(SELECT_SQL)) {
      ps.setString(1, userId);
      try (ResultSet rs = ps.executeQuery()) {
        if (!rs.next()) throw new UserUpdateException("No such user: " + userId);
        return new User(
          userId,
          rs.getString("displayName"),
          rs.getString("email"),
          rs.getString("phoneNumber"),
          rs.getString("password")
        );
      }
    } catch (SQLException e) {
      throw new UserUpdateException("DB error fetching user", e);
    }
  }

  public User updateUser(String userId, String name, String pwd,
                         String email, String phone)
      throws UserUpdateException {
    try (Connection c = DBConnect.getConnection();
         PreparedStatement ps = c.prepareStatement(UPDATE_SQL)) {
      ps.setString(1, name);
      ps.setString(2, pwd);
      ps.setString(3, email);
      ps.setString(4, phone);
      ps.setString(5, userId);

      if (ps.executeUpdate() == 0)
        throw new UserUpdateException("Update failed for: " + userId);
      return new User(userId, name, email, phone, pwd);
    } catch (SQLException e) {
      throw new UserUpdateException("DB error updating user", e);
    }
  }
}
