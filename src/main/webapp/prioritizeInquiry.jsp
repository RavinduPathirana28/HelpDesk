<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Prioritize Inquiries - Hospital Helpdesk</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding: 0; background-color: #f4f6f8; }
        header, nav, footer { background-color: #003366; color: white; padding: 10px; }
        nav a { color: white; margin: 0 15px; text-decoration: none; }
        .container { padding: 20px; }
        .footer-text { font-size: 12px; text-align: center; }

        table {
            width: 100%; border-collapse: collapse; margin-top: 20px;
            background-color: white; box-shadow: 0 0 5px rgba(0,0,0,0.1);
        }
        table th, table td {
            border: 1px solid #ddd; padding: 10px; text-align: left;
        }
        table th { background-color: #003366; color: white; }
        button {
            padding: 5px 10px; margin: 2px;
            background-color: #28a745; color: white; border: none; border-radius: 4px; cursor: pointer;
        }
        .delete-btn {
            background-color: #dc3545; /* red */
        }
        select {
            padding: 5px; border-radius: 4px; border: 1px solid #ccc;
        }
        .action-buttons {
            display: flex; gap: 5px;
        }
    </style>
</head>
<body>

<header>
    <h1><i class="fas fa-hospital"></i> Health Care Hospital Helpdesk</h1>
</header>

<nav>
    <a href="AdminDashboard.jsp">Dashboard</a>
    <a href="viewInquiries.jsp">View Inquiries</a>
    <a href="prioritizeInquiry.jsp">Prioritize Inquiries</a>
    <a href="profile.jsp">Profile</a>
    <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
</nav>

<div class="container">
    <h2>Prioritize Inquiries</h2>

    <table>
        <tr>
            <th>Inquiry ID</th>
            <th>User ID</th>
            <th>Subject</th>
            <th>Current Priority</th>
            <th>Set Priority</th>
            <th>Actions</th>
        </tr>

        <%
            String url = "jdbc:mysql://localhost:3306/helpdesk_db"; // adjust DB name, port if needed
            String username = "root"; // your DB username
            String password = "123456"; // your DB password

            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.jdbc.Driver");
                conn = DriverManager.getConnection(url, username, password);
                stmt = conn.createStatement();
                String query = "SELECT inquiry_id, user_id, subject, priority FROM inquiry";
                rs = stmt.executeQuery(query);

                while (rs.next()) {
                    int inquiryId = rs.getInt("inquiry_id");
                    int userId = rs.getInt("user_id");
                    String subject = rs.getString("subject");
                    String currentPriority = rs.getString("priority");
        %>
        <tr>
            <td><%= inquiryId %></td>
            <td><%= userId %></td>
            <td><%= subject %></td>
            <td><%= currentPriority %></td>
            <td>
                <form action="UpdatePriorityServlet" method="post">
                    <input type="hidden" name="inquiryId" value="<%= inquiryId %>">
                    <select name="priority">
                        <option value="High" <%= "High".equals(currentPriority) ? "selected" : "" %>>High</option>
                        <option value="Medium" <%= "Medium".equals(currentPriority) ? "selected" : "" %>>Medium</option>
                        <option value="Low" <%= "Low".equals(currentPriority) ? "selected" : "" %>>Low</option>
                    </select>
            </td>
            <td class="action-buttons">
                    <button type="submit">Update</button>
                </form>
                <form action="DeleteInquiryServlet" method="post" onsubmit="return confirm('Are you sure you want to delete this inquiry?');">
                    <input type="hidden" name="inquiryId" value="<%= inquiryId %>">
                    <button type="submit" class="delete-btn">Delete</button>
                </form>
            </td>
        </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>");
            } finally {
                if (rs != null) try { rs.close(); } catch (SQLException e) { }
                if (stmt != null) try { stmt.close(); } catch (SQLException e) { }
                if (conn != null) try { conn.close(); } catch (SQLException e) { }
            }
        %>

    </table>
</div>

<footer>
    <div class="footer-text">
        &copy; 2025 Health Care Hospital Helpdesk | Contact: healthcarehospitalhelpdesk@gmail.com | Phone: 081 2555 255 
    </div>
</footer>

</body>
</html>
