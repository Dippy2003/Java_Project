package com.tourist.update;

import com.tourist.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateUserPage")
public class UpdateUserPageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserUpdateService userUpdateService = new UserUpdateService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String userId = request.getParameter("userId");
        try {
            User user = userUpdateService.getUser(userId);
            request.setAttribute("user", user);
            request.getRequestDispatcher("editprofile.jsp")
                   .forward(request, response);
        } catch (UserUpdateException e) {
            // Log and show error page or send 404
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_NOT_FOUND, e.getMessage());
        }
    }
}
