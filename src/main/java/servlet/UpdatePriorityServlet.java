package servlet;

import java.io.IOException;

import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import utils.DBConnection;

@SuppressWarnings("serial")
@WebServlet("/UpdatePriorityServlet")
public class UpdatePriorityServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int inquiryId = Integer.parseInt(request.getParameter("inquiryId"));
        String priority = request.getParameter("priority");

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE inquiry SET priority = ? WHERE inquiry_id = ?";
            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setString(1, priority);
                stmt.setInt(2, inquiryId);
                int rowsUpdated = stmt.executeUpdate();

                if (rowsUpdated > 0) {
                    response.sendRedirect("prioritizeInquiry.jsp");
                } else {
                    response.getWriter().println("Failed to update priority.");
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            response.getWriter().println("Error updating priority: " + e.getMessage());
        }
    }
}
