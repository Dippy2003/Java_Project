package com.staff;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/DeleteStaff")
public class DeleteStaff extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false); // Get existing session (do not create new one)
        
        if (session == null || session.getAttribute("role") == null || !session.getAttribute("role").equals("Admin")) {
            response.sendRedirect("Staff_Login.jsp");
            return;
        }

        int staffId = Integer.parseInt(request.getParameter("staffId"));
        StaffDBUtil.deleteStaff(staffId);
        response.sendRedirect("Admin_Dashboard.jsp");
    }
}
