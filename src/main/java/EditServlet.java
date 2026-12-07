import main.Business.Dentist;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/EditServlet")
public class EditServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String ID;
        String email;
        try {
            ID = request.getParameter("id");
            email = request.getParameter("email");
            HttpSession ses1 = request.getSession();

            if (ID.startsWith("D")) {
                Dentist d1 = new Dentist();
                d1.selectDB(email);
                ses1.setAttribute("d1", d1);
                RequestDispatcher rd = request.getRequestDispatcher("editDentistInfo.jsp");
                rd.forward(request, response);
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        } finally {
            System.out.println("EditServlet ending");
            out.close();
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        processRequest(request, response);
    }
}