package servlet;

import model.Staff;
import services.StaffServices;

import javax.servlet.annotation.WebServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

@SuppressWarnings("serial")
@WebServlet("/UpdateStaffServlet")
public class UpdateStaffServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String sfname = req.getParameter("sfname");
        String slname = req.getParameter("slname");
        String role = req.getParameter("role");

        Staff staff = new Staff();
        staff.setEmail(email);
        staff.setSfname(sfname);
        staff.setSlname(slname);
        staff.setRole(role);

        try {
            StaffServices service = new StaffServices();
            service.updateStaff(staff);
        } catch (Exception e) {
            e.printStackTrace(); // Replace with proper logging
        }

        res.sendRedirect(req.getContextPath() + "/updateStaff.jsp");
    }
}

