//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by FernFlower decompiler)
//

package GuidePackage;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({"/DeleteServlet"})
public class DeleteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public DeleteServlet() {
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        boolean isTrue = GuideController.deletedata(id);
        if (isTrue) {
            String alertMessage = "Data Delete Successfully";
            response.getWriter().println("<script>alert('" + alertMessage + "');  window.location.href='GetAllServlet';</script>");
        } else {
            List<FormDataModel> GuideForm = GuideController.getById(id);
            request.setAttribute("GuideForm", GuideForm);
            RequestDispatcher dispacher = request.getRequestDispatcher("wrong.jsp");
            dispacher.forward(request, response);
        }

    }
}
