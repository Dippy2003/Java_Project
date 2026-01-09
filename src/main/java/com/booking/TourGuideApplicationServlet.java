package com.booking;

import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;

@WebServlet("/submitGuideApplication")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,  // 1 MB
    maxFileSize = 1024 * 1024 * 10,       // 10 MB
    maxRequestSize = 1024 * 1024 * 15     // 15 MB
)
public class TourGuideApplicationServlet extends HttpServlet {

    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        if(contentDisp == null) return null;
        for (String token : contentDisp.split(";")) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf('=') + 1).trim().replace("\"", "");
            }
        }
        return null;
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String fullName = request.getParameter("guide-name");
            String email = request.getParameter("guide-email");
            String phone = request.getParameter("guide-phone");
            String languages = request.getParameter("language-skills");
            String experience = request.getParameter("guide-experience");
            String[] specialtiesArr = request.getParameterValues("guide-specialties");
            String specialties = String.join(",", specialtiesArr != null ? specialtiesArr : new String[]{});
            String about = request.getParameter("guide-about");

            Part resumePart = request.getPart("guide-resume");
            String resumeFileName = null;
            if (resumePart != null && resumePart.getSize() > 0) {
                String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdir();

                resumeFileName = System.currentTimeMillis() + "_" + getFileName(resumePart);
                resumePart.write(uploadPath + File.separator + resumeFileName);
            }

            TourGuideApplication application = new TourGuideApplication(
                    fullName, email, phone, languages, experience, specialties, about, resumeFileName
            );

            TourGuideApplicationDAO dao = new TourGuideApplicationDAO();
            boolean saved = dao.saveApplication(application);

            if (saved) {
                response.sendRedirect("ClearTour_Home.jsp");
            } else {
                request.setAttribute("errorMessage", "Failed to submit application. Try again.");
                request.getRequestDispatcher("application_form.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Unexpected error: " + e.getMessage());
            request.getRequestDispatcher("application_form.jsp").forward(request, response);
        }
    }
}
