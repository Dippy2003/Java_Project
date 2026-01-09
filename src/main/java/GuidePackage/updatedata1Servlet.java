

package GuidePackage;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({"/updatedata1Servlet"})
public class updatedata1Servlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public updatedata1Servlet() {
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String c_number = request.getParameter("c_number");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String sltda = request.getParameter("sltda");
        String route = request.getParameter("route");
        String description = request.getParameter("description");
        boolean isTrue = GuideController.updatedata1(id, name, address, c_number, gender, email, sltda, route, description);
        if (isTrue) {
            List<FormDataModel> GuideForm = GuideController.getById(id);
            request.setAttribute("GuideForm", GuideForm);
            String alertMessage = "Data update Successful";
            response.getWriter().println("<script> alert('" + alertMessage + "'); window.location.href = 'GetAllServlet'</script>");
        } else {
            RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
            dis2.forward(request, response);
        }

    }
}
