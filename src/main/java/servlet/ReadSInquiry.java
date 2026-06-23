package servlet;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.SInquiry;
import services.SInquiryService;

@WebServlet("/ReadSInquiry")
public class ReadSInquiry extends HttpServlet {
	private static final long serialVersionUID = 1L;       

    public ReadSInquiry() {
        super();
    }
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		SInquiryService services=new SInquiryService();
		ArrayList<SInquiry> SInquiry = services.getAllSInquiry();
		request.setAttribute("sinquiry", SInquiry);

		RequestDispatcher dispatcher = request.getRequestDispatcher("staffrespond.jsp");
		dispatcher.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}

}
