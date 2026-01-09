package com.booking;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/MyBookingsServlet")
public class MyBookingsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("LoginNewjsp.jsp");
            return;
        }

        String userId = (String) session.getAttribute("userId");

        BookingDAO bookingDAO = new BookingDAO();
        List<Booking> bookings = bookingDAO.getBookingsByUserId(userId);

        request.setAttribute("bookingsList", bookings);

        RequestDispatcher dispatcher = request.getRequestDispatcher("mybookings.jsp");
        dispatcher.forward(request, response);
    }
}
