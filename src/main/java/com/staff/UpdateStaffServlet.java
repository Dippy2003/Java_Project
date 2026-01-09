package com.staff;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/updateStaff")
public class UpdateStaffServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    HttpSession session = request.getSession(false);

	    if (session == null || session.getAttribute("role") == null || !session.getAttribute("role").equals("Admin")) {
	        response.sendRedirect("LoginNewjsp.jsp");
	        return;
	    }

	    try {
	        int staffId = Integer.parseInt(request.getParameter("staffId"));
	        String name = request.getParameter("name");
	        String position = request.getParameter("position");
	        String email = request.getParameter("email");
	        String phone = request.getParameter("phone");
	        String hireDate = request.getParameter("hireDate");
	        double salary = Double.parseDouble(request.getParameter("salary"));

	        Staff updatedStaff = new Staff(staffId, name, position, email, phone, hireDate, salary);

	        boolean updated = StaffDBUtil.updateStaff(updatedStaff);

	        if (updated) {
	            response.sendRedirect("Admin_Dashboard.jsp");
	        } else {
	            request.setAttribute("errorMessage", "Staff update failed without an exception.");
	            request.getRequestDispatcher("error.jsp").forward(request, response);
	        }
	    } catch (NumberFormatException e) {
	    	//if the salary or staffId is not a valid number)
	        request.setAttribute("errorMessage", "Invalid input format: " + e.getMessage());
	        request.getRequestDispatcher("error.jsp").forward(request, response);
	    } catch (StaffUpdateException e) {
	    	// Handle the custom exception when updating staff fails
	        request.setAttribute("errorMessage", "Error updating staff: " + e.getMessage());
	        request.getRequestDispatcher("error.jsp").forward(request, response);
	    } catch (Exception e) {
	        request.setAttribute("errorMessage", "Unexpected error: " + e.getMessage());
	        request.getRequestDispatcher("error.jsp").forward(request, response);
	    }
	}
}
