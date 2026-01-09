package com.tourist.registration;
import com.customer.*;
import java.sql.*;

public class RegistrationService {
  private static final String CHECK_SQL =
    "SELECT 1 FROM hotel.user WHERE userId = ?";

  private static final String INSERT_SQL =
    "INSERT INTO hotel.user(userId, displayName, email, phoneNumber, password) VALUES (?, ?, ?, ?, ?)";
  //checking whether user already exists.
  public UserRegistrationResponse validateRegistrationRequest(
      String userId, String email, String phone, String displayName, String pwd) {
    try (Connection c = DBConnect.getConnection();
         PreparedStatement ps = c.prepareStatement(CHECK_SQL)) {
      ps.setString(1, userId);
      try (ResultSet rs = ps.executeQuery()) {
        if (rs.next()) {
          return new UserRegistrationResponse("User already exists: " + userId);
        }
      }
      return new UserRegistrationResponse();
    } catch (SQLException e) {
      return new UserRegistrationResponse("DB error during validation");
    }
  }

  public UserRegistrationResponse registerUser(
      String userId, String email, String phone, String displayName, String pwd) {
    try (Connection c = DBConnect.getConnection();
         PreparedStatement ps = c.prepareStatement(INSERT_SQL)) {
      ps.setString(1, userId);
      ps.setString(2, displayName);
      ps.setString(3, email);
      ps.setString(4, phone);
      ps.setString(5, pwd);

      if (ps.executeUpdate() == 0) {
        return new UserRegistrationResponse("Failed to register");
      }
      return new UserRegistrationResponse();
    } catch (SQLException e) {
      return new UserRegistrationResponse("DB error during registration");
    }
  }
}
