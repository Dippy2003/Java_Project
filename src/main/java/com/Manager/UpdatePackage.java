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
import java.util.List;

@MultipartConfig
@WebServlet({"/UpdatePackage"})
public class UpdatePackage extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // Retrieving form data
        int PackageID = Integer.parseInt(request.getParameter("ID"));
        String PackageName = request.getParameter("PackageName");
        String Destination = request.getParameter("Destination");

        // Handle image upload
        String ImagePath = request.getParameter("existingImagePath"); // fallback to existing image
        Part filePart = request.getPart("ImagePath");
        String fileName = getFileName(filePart); // Using alternative method to get the filename

        // If a new image is uploaded
        if (fileName != null && !fileName.isEmpty()) {
            // Define the path to save the image
            String uploadPath = getServletContext().getRealPath("") + File.separator + "pictures";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdir();
            }
            // Save the file
            filePart.write(uploadPath + File.separator + fileName);
            ImagePath = "pictures/" + fileName; // Relative path to access in browser
        }

        // Retrieving other form data
        int DurationDays = Integer.parseInt(request.getParameter("DurationDays"));
        String PackageType = request.getParameter("PackageType");
        int nop = Integer.parseInt(request.getParameter("nop"));
        String transportType = request.getParameter("transportType");

        // Change to double to handle decimal values for price
        double PricePerPerson = Double.parseDouble(request.getParameter("PricePerPerson"));

        String Description = request.getParameter("Description");
        String AvailableFrom = request.getParameter("AvailableFrom");
        String AvailableTo = request.getParameter("AvailableTo");

        // Updating data in the database
        boolean isTrue = packageController.updatedata(PackageID, PackageName, Destination, ImagePath, DurationDays, PackageType, nop, transportType, (long) PricePerPerson, Description, AvailableFrom, AvailableTo);

        // Handling the response based on success or failure
        if (isTrue) {
            List<Package> packageDetails = packageController.getById(PackageID);
            request.setAttribute("packageDetails", packageDetails);

            String alertMessage = "Data Updated Successfully";
            response.getWriter().println("<script> alert('" + alertMessage + "'); window.location.href='GetAllYServlet?userType=Manager'; </script>");
        } else {
            RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
            dis2.forward(request, response);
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
