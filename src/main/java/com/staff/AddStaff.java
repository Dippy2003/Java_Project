package com.staff;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.customer.DBConnect;

import java.sql.*;

@WebServlet("/addStaff")
public class AddStaff extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("role") == null || !session.getAttribute("role").equals("Admin")) {
            response.sendRedirect("LoginNewjsp.jsp");
            return;
        }

        // Collect parameters
        String name = request.getParameter("name");
        String position = request.getParameter("position");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String hireDate = request.getParameter("hireDate");
        double salary = Double.parseDouble(request.getParameter("salary"));
        String password = request.getParameter("password");

        // Create Staff object
        Staff newStaff = new Staff(0, name, position, email, phone, hireDate, salary, password);

        // Call model to add staff
        boolean success = StaffDBUtil.addStaff(newStaff);

        if(success) {
            response.sendRedirect("Admin_Dashboard.jsp");
        } else {
            // handle failure (e.g., send error message or redirect to error page)
            response.sendRedirect("AddStaffForm.jsp?error=AddFailed");
        }
    }
}
