package com.customer;
import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/EditUserServlet")
public class EditUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Check if user is logged in and is an admin
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("role") == null || !session.getAttribute("role").equals("Admin")) {
            response.sendRedirect("LoginNewjsp.jsp");
            return;
        }
        
        try {
            // Get the user ID from the request
            String userIdStr = request.getParameter("userId");
            if (userIdStr == null || userIdStr.trim().isEmpty()) {
                throw new IllegalArgumentException("User ID is required");
            }
            
            int userId = Integer.parseInt(userIdStr);
            
            // Fetch the customer information
            Customer customer = CustomerDBUtil.getCustomerById(userId);
            
            if (customer != null) {
                // Set the customer as an attribute in the request
                request.setAttribute("customer", customer);
                
                // Forward to the edit page - use the correct JSP name from your paste-2.txt
                RequestDispatcher dispatcher = request.getRequestDispatcher("edituseradmin.jsp");
                dispatcher.forward(request, response);
            } else {
                // If customer not found, redirect back to admin dashboard with an error message
                request.setAttribute("errorMessage", "Customer not found.");
                RequestDispatcher dispatcher = request.getRequestDispatcher("adminDashboard.jsp");
                dispatcher.forward(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid user ID format.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("adminDashboard.jsp");
            dispatcher.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            // Handle errors
            request.setAttribute("errorMessage", "Error retrieving customer: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("adminDashboard.jsp");
            dispatcher.forward(request, response);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // For POST requests, simply forward to doGet
        doGet(request, response);
    }
}