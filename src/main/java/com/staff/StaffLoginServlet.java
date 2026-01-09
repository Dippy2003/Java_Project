package com.staff;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import GuidePackage.GetAllServlet;

@WebServlet("/StaffLoginServlet")
public class StaffLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("Staffusername");
        String password = request.getParameter("Staffpassword");

        boolean isValidUser = StaffDBUtil.validate(username, password);

        if (isValidUser) {
            Staff staff = StaffDBUtil.getStaffByUsername(username);//If valid, fetches the Staff object (user data including role).

            if (staff != null) {
                HttpSession session = request.getSession(true); // Create session if it doesn't exist
                session.setAttribute("username", username); // Store username in session
                session.setAttribute("role", staff.getPosition()); // Store role (admin, CP, GUIDE.)

                // Redirect based on role
                String position = staff.getPosition();
                switch (position) {
                    case "Admin":
                        response.sendRedirect("Admin_Dashboard.jsp");
                        break;
                    case "CP":
                        response.sendRedirect("homeTGM.jsp");
                        break;
                    case "Guide":
                        response.sendRedirect("GetAllServlet");
                        break;
                    default:
                        showErrorMessage(response, "Unknown role. Please contact admin.");
                        break;
                }
            } else {
                showErrorMessage(response, "Staff not found. Please check your username and password.");
            }
        } else {
            showErrorMessage(response, "Your username or password is incorrect.");
        }
    }

    private void showErrorMessage(HttpServletResponse response, String message) throws IOException {
        PrintWriter out = response.getWriter();
        out.println("<script type='text/javascript'>");
        out.println("alert('" + message + "');");
        out.println("location ='LoginNewjsp.jsp';");
        out.println("</script>");
    }
}
