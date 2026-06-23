package servlet;

import model.customerInquiry;
import services.customerInquiryService;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/InquiryView")
public class inquiryInfo extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public inquiryInfo() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("userEmail") != null) {
            String email = (String) session.getAttribute("userEmail");

            customerInquiryService service = new customerInquiryService();
            List<customerInquiry> inquiryList = service.getInquiriesByEmail(email);

            request.setAttribute("inquiryList", inquiryList);

            RequestDispatcher dispatcher = request.getRequestDispatcher("customerviewinquiry.jsp");
            dispatcher.forward(request, response);
        } else {
            response.sendRedirect("login.jsp");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
