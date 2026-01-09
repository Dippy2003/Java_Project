package com.booking;

import com.customer.DBConnect;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class BookingPageServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String userId = (String) session.getAttribute("userId");

        // Optional: fetch fresh user data from DB if needed
        if (session.getAttribute("fullName") == null || session.getAttribute("email") == null || session.getAttribute("phone") == null) {
            try (Connection conn = DBConnect.getConnection();
                 PreparedStatement ps = conn.prepareStatement("SELECT displayName, email, phoneNumber FROM user WHERE userId = ?")) {
                ps.setString(1, userId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        session.setAttribute("fullName", rs.getString("displayName"));
                        session.setAttribute("email", rs.getString("email"));
                        session.setAttribute("phone", rs.getString("phoneNumber"));
                    }
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        // Get package id param and fetch package details
        String packageIdStr = req.getParameter("packageID");
        if (packageIdStr == null) {
            resp.sendRedirect("booking.jsp");  // fallback
            return;
        }

        int packageID = Integer.parseInt(packageIdStr);
        Package pkg = PackageDBUtil.getPackageById(packageID);
        if (pkg == null) {
            resp.sendRedirect("booking.jsp");
            return;
        }

        // Set package details as request attributes for JSP
        req.setAttribute("packageID", pkg.getPackageID());
        req.setAttribute("packageName", pkg.getPackageName());
        req.setAttribute("destination", pkg.getDestination());
        req.setAttribute("duration", String.valueOf(pkg.getDurationDays()));
        req.setAttribute("packageType", pkg.getPackageType());
        req.setAttribute("basePrice", pkg.getPricePerPerson());

        req.getRequestDispatcher("Booking_now.jsp").forward(req, resp);
    }
}
