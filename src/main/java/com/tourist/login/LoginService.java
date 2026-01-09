package com.tourist.login;

import com.customer.DBConnect;
import com.tourist.User;

import java.sql.*;

public class LoginService {
    private static final String SQL = "SELECT password, displayName, email, phoneNumber FROM hotel.user WHERE userId = ?";

    //validating the login credentials
    public User validateAndGetUser(String userId, String password) throws LoginException {
        try (Connection c = DBConnect.getConnection(); PreparedStatement ps = c.prepareStatement(SQL)) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) throw new LoginException("User not found");

                String dbPwd = rs.getString("password");

                // Validating the password
                if (!password.equals(dbPwd)) {
                    throw new LoginException("Incorrect password");
                }

                return new User(
                        userId,
                        rs.getString("displayName"),
                        rs.getString("email"),
                        rs.getString("phoneNumber"),
                        password
                );
            }
        } catch (SQLException e) {
            throw new LoginException("DB error", e);
        }
    }
}
