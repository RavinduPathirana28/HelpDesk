package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.SInquiry;
import services.SInquiryService;

@WebServlet("/AddNewSInquiry")
public class AddNewSInquiry extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public AddNewSInquiry() {
        super();
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		SInquiry newinquiry = new SInquiry();
		newinquiry.setEmail(request.getParameter("email"));
		newinquiry.setSubject(request.getParameter("subject"));
		newinquiry.setMessage(request.getParameter("message"));
		
		SInquiryService service = new SInquiryService();
		
		
		try {
			service.SInquiry(newinquiry);
			response.sendRedirect("admin.jsp");
		}catch(Exception e) {
			e.printStackTrace();
			request.setAttribute("eror", "Userr registation failed. plz try again");
			request.getRequestDispatcher("registration.jsp").forward(request, response);
			
		}
	}

}
