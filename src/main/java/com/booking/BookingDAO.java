package com.booking;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.customer.DBConnect;

public class BookingDAO {
	private final String url = "jdbc:mysql://localhost:3306/hotel";  
    private final String user = "root";  
    private final String password = "1234"; 

    private static final String SELECT_BY_USERID = "SELECT * FROM bookingsnew WHERE userId = ?";
    private static final String INSERT_SQL = "INSERT INTO bookingsnew "
        + "(userId, package_id, customer_name, email, phone, travel_date, adults, children, accommodation_type, transport_type, meal_plan, additional_services, special_requests, total_price, booking_date) "
        + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())";

    public boolean saveBooking(Booking booking) {
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(INSERT_SQL)) {

            ps.setString(1, booking.getUserId());
            ps.setString(2, booking.getPackageID());
            ps.setString(3, booking.getFullName());
            ps.setString(4, booking.getEmail());
            ps.setString(5, booking.getPhone());
            ps.setString(6, booking.getTravelDate());
            ps.setInt(7, booking.getNumberOfAdults());
            ps.setInt(8, booking.getNumberOfChildren());
            ps.setString(9, booking.getAccommodationType());
            ps.setString(10, booking.getTransportType());
            ps.setString(11, booking.getMealPlan());
            ps.setString(12, booking.getAdditionalServices());
            ps.setString(13, booking.getSpecialRequests());
            ps.setDouble(14, booking.getTotalPrice());

            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    public List<Booking> getBookingsByUserId(String userId) {
        List<Booking> bookings = new ArrayList<>();

        try (Connection conn = DriverManager.getConnection(url, user, password);
             PreparedStatement stmt = conn.prepareStatement(SELECT_BY_USERID)) {

            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Booking b = new Booking(
                    rs.getString("booking_id"),
                    rs.getString("package_id"),
                    rs.getString("customer_name"),
                    rs.getString("email"),
                    rs.getString("phone"),
                    rs.getString("travel_date"),
                    rs.getInt("adults"),
                    rs.getInt("children"),
                    rs.getString("accommodation_type"),
                    rs.getString("transport_type"),
                    rs.getString("meal_plan"),
                    rs.getString("additional_services"),
                    rs.getString("special_requests"),
                    rs.getDouble("total_price"),
                    rs.getString("booking_date")
                );
                bookings.add(b);
            }
            rs.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return bookings;
    }
}
