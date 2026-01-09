package com.Manager;

import java.io.File;
import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@MultipartConfig
@WebServlet({"/insertServlet"})
public class insertServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve form parameters
        String PackageName = request.getParameter("PackageName");
        String Destination = request.getParameter("Destination");

        // Handle the image upload
        Part filePart = request.getPart("ImagePath");
        String fileName = getFileName(filePart); // Using alternative method to get the filename

        if (fileName != null && !fileName.isEmpty()) {
            // Define the path to save the image
            String uploadPath = getServletContext().getRealPath("") + File.separator + "pictures";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdir();
            }
            // Save the file to the server
            filePart.write(uploadPath + File.separator + fileName);
            String ImagePath = "pictures/" + fileName; // relative path to access in browser

            // Retrieve other form parameters
            int DurationDays = Integer.parseInt(request.getParameter("DurationDays"));
            String PackageType = request.getParameter("PackageType");
            int nop = Integer.parseInt(request.getParameter("nop"));
            String transportType = request.getParameter("transportType");
            long PricePerPerson = Long.parseLong(request.getParameter("PricePerPerson"));
            String Description = request.getParameter("Description");
            String AvailableFrom = request.getParameter("AvailableFrom");
            String AvailableTo = request.getParameter("AvailableTo");

            // Insert data into the database
            boolean isTrue = packageController.insertdata(PackageName, Destination, ImagePath, DurationDays, PackageType, nop, transportType, PricePerPerson, Description, AvailableFrom, AvailableTo);

            // Handle success or failure
            if (isTrue) {
                String alertMessage = "Data Inserted Successfully";
                response.getWriter().println("<script> alert('" + alertMessage + "'); window.location.href='GetAllYServlet?userType=Manager';</script>");
            } else {
                // Forward to the error page if insertion fails
                RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
                dis2.forward(request, response);
            }
        }
    }

    // Method to extract the filename from the Content-Disposition header
    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("Content-Disposition");
        for (String cd : contentDisposition.split(";")) {
            if (cd.trim().startsWith("filename")) {
                String filename = cd.substring(cd.indexOf('=') + 1).trim().replace("\"", "");
                return filename;
            }
        }
        return null;
    }
}
