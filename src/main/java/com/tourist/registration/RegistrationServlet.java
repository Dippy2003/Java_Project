package com.tourist.registration;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/insert")
public class RegistrationServlet extends HttpServlet {
  private final RegistrationService svc = new RegistrationService();

  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {
    String userId      = req.getParameter("userId");
    String displayName = req.getParameter("displayName");
    String email       = req.getParameter("email");
    String phone       = req.getParameter("phoneNumber");
    String password    = req.getParameter("password");

    UserRegistrationResponse validation =
      svc.validateRegistrationRequest(userId, email, phone, displayName, password);

    if (!validation.isSuccessful()) {
      req.setAttribute("errorMessage", validation.getError());
      req.getRequestDispatcher("registration.jsp").forward(req, res);
      return;
    }

    UserRegistrationResponse reg =
      svc.registerUser(userId, email, phone, displayName, password);

    if (reg.isSuccessful()) {
      req.getRequestDispatcher("LoginNewjsp.jsp").forward(req, res);
    } else {
      req.setAttribute("errorMessage", reg.getError());
      req.getRequestDispatcher("unsuccess.jsp").forward(req, res);
    }
  }
}
