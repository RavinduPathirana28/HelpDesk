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
@WebServlet("/DeleteInquiryServlet")
public class DeleteInquiryServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int inquiryId = Integer.parseInt(request.getParameter("inquiryId"));

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "DELETE FROM inquiry WHERE inquiry_id = ?";
            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setInt(1, inquiryId);
                int rowsDeleted = stmt.executeUpdate();

                if (rowsDeleted > 0) {
                    response.sendRedirect("prioritizeInquiry.jsp");
                } else {
                    response.getWriter().println("Failed to delete inquiry.");
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            response.getWriter().println("Error deleting inquiry: " + e.getMessage());
        }
    }
}

