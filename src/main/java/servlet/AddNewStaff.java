package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Staff;
import services.NewStaffService;

@WebServlet("/AddNewStaff")
public class AddNewStaff extends HttpServlet {
	private static final long serialVersionUID = 1L;
         
    public AddNewStaff() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		Staff newstaff = new Staff();
		newstaff.setSfname(request.getParameter("sfname"));
		newstaff.setSlname(request.getParameter("slname"));
		newstaff.setEmail(request.getParameter("email"));
		newstaff.setPassword(request.getParameter("password"));
		
		NewStaffService service = new NewStaffService();
		
		
		try {
			service.regNewUser(newstaff);
			response.sendRedirect("logIn.jsp");
		}catch(Exception e) {
			e.printStackTrace();
			request.setAttribute("eror", "Userr registation failed. plz try again");
			request.getRequestDispatcher("addstaff.jsp").forward(request, response);
			
		}	}

}
