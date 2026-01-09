package com.Manager;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({"/GetAllYServlet"})
public class GetAllYServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Package> allPackages = packageController.getAllPackages();
        request.setAttribute("allPackages", allPackages);
        String userType = request.getParameter("userType");
        String dispatcherTarget = "Manager".equals(userType) ? "DisplayPackageDetails.jsp" : "DisplayPackageDetails(forCustomer).jsp";
        RequestDispatcher dispatcher = request.getRequestDispatcher(dispatcherTarget);
        dispatcher.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doGet(request, response);
    }
}
