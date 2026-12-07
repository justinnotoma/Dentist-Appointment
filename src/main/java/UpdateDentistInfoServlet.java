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

@WebServlet("/UpdateDentistInfoServlet")
public class UpdateDentistInfoServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String ID;
        String password;
        String firstName;
        String lastName;
        String email;
        String office;
        try {
            HttpSession ses1 = request.getSession();
            ID = request.getParameter("id");
            password = request.getParameter("password");
            firstName = request.getParameter("first-name");
            lastName = request.getParameter("last-name");
            email = request.getParameter("email");
            office = request.getParameter("office");

            Dentist d1 = new Dentist();
            d1.updateInfo(ID, password, firstName, lastName, email, Integer.parseInt(office));
            d1.selectDBByID(ID);
            System.out.println("Store ID: " + ID);
            System.out.println("ID: " + d1.getId());
            System.out.println("first name: " + d1.getFirstName());

            ses1.setAttribute("d1", d1);
            RequestDispatcher rd = request.getRequestDispatcher("dentistInfo.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            throw new RuntimeException(e);
        } finally {
            System.out.println("UpdateInfoServlet ending");
            out.close();
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        processRequest(request, response);
    }
}