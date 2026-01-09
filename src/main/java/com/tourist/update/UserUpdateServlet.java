package com.tourist.update;

import com.tourist.User;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/update")
public class UserUpdateServlet extends HttpServlet {
  private final UserUpdateService svc = new UserUpdateService();

  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {
    try {
      User updated = svc.updateUser(
        req.getParameter("userId"),
        req.getParameter("displayName"),
        req.getParameter("password"),
        req.getParameter("email"),
        req.getParameter("phoneNumber")
      );
      req.setAttribute("user", updated);
      req.getRequestDispatcher("profile.jsp").forward(req, res);

    } catch (UserUpdateException e) {
      req.setAttribute("error", e.getMessage());
      req.getRequestDispatcher("editprofile.jsp").forward(req, res);
    }
  }
}
