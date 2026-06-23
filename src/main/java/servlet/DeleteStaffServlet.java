package servlet;

import services.StaffServices;
import javax.servlet.annotation.WebServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

@SuppressWarnings("serial")
@WebServlet("/DeleteStaffServlet")
public class DeleteStaffServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String email = req.getParameter("email");

        try {
            StaffServices service = new StaffServices();
            service.deleteStaff(email);
        } catch (Exception e) {
            e.printStackTrace();
        }

        res.sendRedirect("updateStaff.jsp");
    }
}
