//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by FernFlower decompiler)
//

package GuidePackage;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({"/InsertDataServlet"})
public class InsertDataServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public InsertDataServlet() {
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String c_number = request.getParameter("c_number");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String sltda = request.getParameter("sltda");
        String route = request.getParameter("route");
        String description = request.getParameter("description");
        boolean isTrue = GuideController.insertdata(name, address, c_number, gender, email, sltda, route, description);
        if (isTrue) {
            String alertMessage = "Data Insert Successful";
            response.getWriter().println("<script> alert('" + alertMessage + "'); window.location.href = 'GetAllServlet'</script>");
        } else {
            RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
            dis2.forward(request, response);
        }

    }
}
