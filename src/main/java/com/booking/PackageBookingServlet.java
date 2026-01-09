package com.booking;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/PackageBookingServlet")
public class PackageBookingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String userId = (String) session.getAttribute("userId");

        try {
            String packageID = req.getParameter("packageID");
            String fullName = req.getParameter("fullName");
            String email = req.getParameter("email");
            String phone = req.getParameter("phone");
            String travelDate = req.getParameter("travelDate");
            int numberOfAdults = Integer.parseInt(req.getParameter("numberOfAdults"));
            int numberOfChildren = Integer.parseInt(req.getParameter("numberOfChildren"));
            String accommodationType = req.getParameter("accommodationType");
            String transportType = req.getParameter("transportType");
            String mealPlan = req.getParameter("mealPlan");
            String[] additionalServices = req.getParameterValues("additionalServices");
            String specialRequests = req.getParameter("specialRequests");
            double totalPrice = Double.parseDouble(req.getParameter("calculatedTotalPrice"));

            String additionalServicesStr = "";
            if (additionalServices != null) {
                additionalServicesStr = String.join(", ", additionalServices);
            }

            Booking booking = new Booking(userId, packageID, fullName, email, phone, travelDate,
                                          numberOfAdults, numberOfChildren, accommodationType,
                                          transportType, mealPlan, additionalServicesStr,
                                          specialRequests, totalPrice);

            BookingDAO bookingDAO = new BookingDAO();
            boolean success = bookingDAO.saveBooking(booking);

            if (success) {
                req.setAttribute("packageName", req.getParameter("packageName"));
                req.setAttribute("fullName", fullName);
                req.setAttribute("travelDate", travelDate);
                req.setAttribute("totalPrice", String.valueOf(totalPrice));
                req.getRequestDispatcher("booking_confirmation.jsp").forward(req, resp);
            } else {
                req.setAttribute("errorMessage", "Booking failed. Try again.");
                req.getRequestDispatcher("Booking_now.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("errorMessage", "Unexpected error: " + e.getMessage());
            req.getRequestDispatcher("Booking_now.jsp").forward(req, resp);
        }
    }
}
