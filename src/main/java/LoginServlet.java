import main.Business.Dentist;
import main.Business.Patient;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String email;
        String password;
        try {
            email = request.getParameter("email");
            password = request.getParameter("password");

            HttpSession ses1 = request.getSession();

            Patient p1 = new Patient();
            p1.selectDB(email);
            Dentist d1 = new Dentist();
            d1.selectDB(email);

            if (p1.getEmail().isEmpty() && d1.getEmail().isEmpty()) {
//                Invalid Login
                RequestDispatcher rd = request.getRequestDispatcher("errorLogin.html");
                rd.forward(request, response);
            } else if (p1.getEmail().equals(email) && p1.getPassword().equals(password)) {
//                Valid login for patient
                ses1.setAttribute("p1", p1);
                RequestDispatcher rd = request.getRequestDispatcher("patientInfo.jsp");
                rd.forward(request, response);
            } else if (d1.getEmail().equals(email) && d1.getPassword().equals(password)) {
//                Valid login for Dentist
                ses1.setAttribute("d1", d1);
                RequestDispatcher rd = request.getRequestDispatcher("dentistInfo.jsp");
                rd.forward(request, response);
            } else {
//                Invalid Login
                RequestDispatcher rd = request.getRequestDispatcher("errorLogin.html");
                rd.forward(request, response);
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        } finally {
            System.out.println("LoginServlet ending");
            out.close();
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        processRequest(request, response);
    }
}