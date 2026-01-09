package com.Manager;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({"/DeletePackage"})
public class DeletePackage extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public DeletePackage() {
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int PackageID = Integer.parseInt(request.getParameter("ID"));
        boolean isTrue = packageController.deletedata(PackageID);
        if (isTrue) {
            String alertMessage = "Data Delete Successfully";
            response.getWriter().println("<script> alert('" + alertMessage + "'); window.location.href='GetAllYServlet?userType=Manager'; </script>");
        } else {
            List<Package> packageDetails = packageController.getById(PackageID);
            request.setAttribute("packageDetails", packageDetails);
            RequestDispatcher dispatcher = request.getRequestDispatcher("wrong.jsp");
            dispatcher.forward(request, response);
        }
    }
}
