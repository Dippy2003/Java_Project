package com.tourist.login;

import com.tourist.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginUserServlet")
public class LoginUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final LoginService loginService = new LoginService(); //initialize the service object

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String userId = request.getParameter("userId");
        String password = request.getParameter("password");

        try {
            User user = loginService.validateAndGetUser(userId, password);

            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("fullName", user.getDisplayName());
            session.setAttribute("email", user.getEmail());
            session.setAttribute("phone", user.getPhoneNumber());

            response.sendRedirect("profile.jsp");  // or homepage

        } catch (LoginException e) {
            request.setAttribute("errorMessage", e.getMessage());
            request.getRequestDispatcher("LoginNewjsp.jsp").forward(request, response);
        }
    }
}
