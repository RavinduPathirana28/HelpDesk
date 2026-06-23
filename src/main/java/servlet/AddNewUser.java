package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.User;
import services.NewUserService;


@WebServlet("/AddNewUser")
public class AddNewUser extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
  
    public AddNewUser() {
        super();
     
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		User newuser = new User();
		newuser.setFirstname(request.getParameter("fname"));
		newuser.setLastname(request.getParameter("lname"));
		newuser.setEmail(request.getParameter("email"));
		newuser.setPhone(request.getParameter("phone"));
		newuser.setAddress(request.getParameter("address"));
		newuser.setPassword(request.getParameter("password"));
		
		NewUserService service = new NewUserService();
		
		
		try {
			service.regNewUser(newuser);
			response.sendRedirect("logIn.jsp");
		}catch(Exception e) {
			e.printStackTrace();
			request.setAttribute("eror", "Userr registation failed. plz try again");
			request.getRequestDispatcher("registration.jsp").forward(request, response);
			
		}
		
	}

}
