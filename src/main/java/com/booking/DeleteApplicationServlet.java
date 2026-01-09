package com.booking;

import java.io.File;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DeleteApplicationServlet")
public class DeleteApplicationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private TourGuideApplicationDAO dao = new TourGuideApplicationDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String applicationIdStr = request.getParameter("applicationId");
        System.out.println("DeleteApplicationServlet received applicationId: " + applicationIdStr);

        if (applicationIdStr == null || applicationIdStr.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Application ID is required");
            request.getRequestDispatcher("viewApplications.jsp").forward(request, response);
            return;
        }

        int applicationId;
        try {
            applicationId = Integer.parseInt(applicationIdStr);
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid application ID format");
            request.getRequestDispatcher("viewApplications.jsp").forward(request, response);
            return;
        }

        try {
            // Get resume path before deleting the record
            String resumePath = dao.getResumePathById(applicationId);
            System.out.println("Resume path for deletion: " + resumePath);

            // Delete from database first
            boolean deleted = dao.deleteApplicationById(applicationId);
            System.out.println("Delete operation result: " + deleted);

            if (deleted) {
                // Now try to delete the file if applicable
                if (resumePath != null && !resumePath.trim().isEmpty()) {
                    String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                    System.out.println("Upload path: " + uploadPath);
                    
                    boolean fileDeleted = FileUtil.deleteFile(uploadPath, resumePath);
                    System.out.println("Resume file deleted: " + fileDeleted);
                }
                
                // Set a success message
                request.getSession().setAttribute("successMessage", "Application deleted successfully");
            } else {
                // If database deletion failed
                request.getSession().setAttribute("errorMessage", "Failed to delete application from database");
            }

            // Redirect to JSP after operation (using PRG pattern)
            response.sendRedirect("viewApplications.jsp");
            
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Error in DeleteApplicationServlet: " + e.getMessage());
            request.getSession().setAttribute("errorMessage", "Error deleting application: " + e.getMessage());
            response.sendRedirect("viewApplications.jsp");
        }
    }
}