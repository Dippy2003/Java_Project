package com.booking;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DisplayServlet")
public class DisplayServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String imageId = request.getParameter("imageId");
        int id = Integer.parseInt(imageId);

        Connection connection = null;
        String imgFileName = null;
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/yourdb", "root", "yourpassword");

            String query = "SELECT * FROM packages WHERE PackageID = ?";
            PreparedStatement stmt = connection.prepareStatement(query);
            stmt.setInt(1, id);

            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                imgFileName = rs.getString("ImagePath");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("img", imgFileName);
        request.setAttribute("id", imageId);
        RequestDispatcher rd = request.getRequestDispatcher("displayImage.jsp");
        rd.forward(request, response);
    }
}
