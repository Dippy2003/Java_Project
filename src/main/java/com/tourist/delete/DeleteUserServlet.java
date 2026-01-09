package com.tourist.delete;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/delete")
public class DeleteUserServlet extends HttpServlet {
  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {
    String id = req.getParameter("userId");
    try {
      boolean ok = new DeleteService().deleteUser(id);
      if (ok) res.sendRedirect(req.getContextPath() + "/LoginNewjsp.jsp");
      else    res.sendError(HttpServletResponse.SC_NOT_FOUND, "User not found");
    } catch (DeleteException e) {
      res.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Delete failed: " + e.getMessage());
    }
  }
}
