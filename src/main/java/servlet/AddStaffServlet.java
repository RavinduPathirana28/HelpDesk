package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddStaffServlet")
public class AddStaffServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Update with your actual database configuration
    private static final String DB_URL = "jdbc:mysql://localhost:3306/helpdesk_db";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "123456"; // ← change this to your real DB password

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String sfname = request.getParameter("sfname");
        String slname = request.getParameter("slname");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            String sql = "INSERT INTO admin (sfname, slname, email, password, role) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, sfname);
            stmt.setString(2, slname);
            stmt.setString(3, email);
            stmt.setString(4, password);
            stmt.setString(5, role);

            int rows = stmt.executeUpdate();
            if (rows > 0) {
                response.sendRedirect("admin.jsp");
            } else {
                out.println("<h3>Failed to add staff member.</h3>");
            }

            stmt.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace(out); // for debugging
        }
    }
}
