package com.customer;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/UpdateCustomerServlet")
public class UpdateCustomerServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Redirect to admin dashboard for GET requests
        response.sendRedirect("adminDashboard.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Check if user is logged in and is an admin
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("role") == null || !session.getAttribute("role").equals("Admin")) {
            response.sendRedirect("LoginNewjsp.jsp");
            return;
        }

        try {
            // Get parameters from the request
            String userIdStr = request.getParameter("userId");
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            // Validate required fields
            if (userIdStr == null || name == null || email == null || phone == null || username == null) {
                throw new IllegalArgumentException("Required fields are missing");
            }

            int userId = Integer.parseInt(userIdStr);
            boolean isSuccess;

            // Check if password is provided
            if (password != null && !password.isEmpty()) {
                // Update with new password
                isSuccess = CustomerDBUtil.updateCustomer(userId, name, email, phone, username, password);
            } else {
                // Update without changing password
                isSuccess = CustomerDBUtil.updateCustomerNoPassword(userId, name, email, phone, username);
            }

            if (isSuccess) {
                // Add success message to session instead of request
                session.setAttribute("successMessage", "Customer updated successfully.");
            } else {
                // Add error message to session instead of request
                session.setAttribute("errorMessage", "Failed to update customer. Please try again.");
            }

            // Redirect back to admin dashboard
            response.sendRedirect("Admin_Dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            // Add error message to session
            HttpSession sesn = request.getSession();
            sesn.setAttribute("errorMessage", "Error updating customer: " + e.getMessage());
            response.sendRedirect("adminDashboard.jsp");
        }
    }
}