package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.customerInquiry;
import services.customerInquiryService;


@WebServlet("/AddCustomerInquiry")
public class AddCustomerInquiry extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public AddCustomerInquiry() {
        super();
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		customerInquiry newinqry = new customerInquiry();
		
		newinqry.setInquiry(request.getParameter("inquiry"));
		newinqry.setEmail(request.getParameter("email"));
		newinqry.setPhone(request.getParameter("phone"));
		
		customerInquiryService service =new  customerInquiryService();
		try {
			service.newInquiry(newinqry);
			response.sendRedirect("Userhome.jsp");
			
		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("Erorr", "Submit Inquiry failed");
			request.getRequestDispatcher("submitInquiry.jsp").forward(request, response);
		}
		
		doGet(request, response);
	}

}



