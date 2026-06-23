package servlet;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.User;
import services.NewUserService;

@SuppressWarnings("serial")
@WebServlet("/UserLogin")
public class UserLogin extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User loginAttempt = new User();
        loginAttempt.setEmail(email);
        loginAttempt.setPassword(password);

        NewUserService services = new NewUserService();
        User validatedUser = services.validation(loginAttempt);

        if (validatedUser != null) {
        	
            HttpSession session = request.getSession();
            session.setAttribute("userEmail", validatedUser.getEmail());
            session.setAttribute("userdetails", validatedUser);

            String userType = validatedUser.getRole();

            RequestDispatcher dispatcher;
            if ("patient".equalsIgnoreCase(userType)) {
                dispatcher = request.getRequestDispatcher("Userhome.jsp");
            } else if ("doctor".equalsIgnoreCase(userType)) {
                dispatcher = request.getRequestDispatcher("staffinquiry.jsp");
            } else if ("admin".equalsIgnoreCase(userType)) {
                dispatcher = request.getRequestDispatcher("admin.jsp");
            } else if ("cutsomeragent".equalsIgnoreCase(userType)) {
                dispatcher = request.getRequestDispatcher("AgentDashboard.jsp");
            } else {
                dispatcher = request.getRequestDispatcher("uknown.jsp");
            }
            dispatcher.forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Invalid email or password.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("logIn.jsp");
            dispatcher.forward(request, response);
        }
    }
}
