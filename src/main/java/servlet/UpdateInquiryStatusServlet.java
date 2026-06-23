package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import utils.DBConnection;


@SuppressWarnings("serial")
@WebServlet("/UpdateInquiryStatusServlet")
public class UpdateInquiryStatusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String inquiryIdStr = request.getParameter("inquiryId");
        String newStatus = request.getParameter("newStatus");

        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            int inquiryId = Integer.parseInt(inquiryIdStr);

            // Get connection using DBConnect class
            conn = DBConnection.getConnection();

            // Prepare update statement
            String sql = "UPDATE inquiry SET status = ? WHERE inquiry_id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, newStatus);
            stmt.setInt(2, inquiryId);

            int rowsUpdated = stmt.executeUpdate();

            if (rowsUpdated > 0) {
                System.out.println("Inquiry ID " + inquiryId + " updated to status: " + newStatus);
            }

            // Redirect back to view page
            response.sendRedirect("viewInquiries.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } finally {
            try {
                if (stmt != null) stmt.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
            try {
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
