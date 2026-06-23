<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Staff - Hospital Help Desk</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f4f6f8;
        }
        header, nav, footer {
            background-color: #003366;
            color: white;
            padding: 15px;
        }
        nav a {
            color: white;
            margin: 0 15px;
            text-decoration: none;
        }
        .container {
            padding: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: white;
            box-shadow: 0 0 8px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }
        th {
            background-color: #003366;
            color: white;
        }
        input[type="text"], input[type="email"] {
            width: 100%;
            padding: 6px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .action-buttons {
            display: flex;
            gap: 5px;
        }
        .action-buttons button {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            color: white;
        }
        .update-btn {
            background-color: #28a745;
        }
        .delete-btn {
            background-color: #dc3545;
        }
        footer {
            text-align: center;
            font-size: 12px;
        }
    </style>
</head>
<body>

<header>
    <h1><i class="fas fa-user-cog"></i> Manage Staff - Health Care Hospital Helpdesk</h1>
</header>

<nav>
    <a href="Admin.jsp">Dashboard</a>
    <a href="Admin.jsp">Add Staff</a>
    <!--  <a href="ManageStaff.jsp">Manage Staff</a> -->
    <a href="logout.jsp">Logout</a>
</nav>

<div class="container">
    <h2>Staff Members</h2>

    <%
        String url = "jdbc:mysql://localhost:3306/helpdesk";
        String user = "root";
        String password = "123456";

        try {
            Class.forName("com.mysql.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(url, user, password);
                 Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT * FROM new_table")) {

                out.println("<table>");
                out.println("<tr><th>Name</th><th>Role</th><th>Email</th><th>Actions</th></tr>");

                while (rs.next()) {
                    String name = rs.getString("sName");
                    String role = rs.getString("role");
                    String email = rs.getString("email");
    %>
    <form action="<%= request.getContextPath() %>/UpdateStaffServlet" method="post">
        <tr>
            <td><input type="text" name="sName" value="<%= name %>"></td>
            <td><input type="text" name="role" value="<%= role %>"></td>
            <td><input type="email" name="email" value="<%= email %>" readonly></td>
            <td class="action-buttons">
                <button class="update-btn" type="submit">Update</button>
                <a href="<%= request.getContextPath() %>/DeleteStaffServlet?email=<%= email %>" class="delete-btn" style="text-decoration:none;padding:6px 12px;background-color:#dc3545;border-radius:4px;color:white;">Delete</a>
            </td>
        </tr>
    </form>
    <%
                }
                out.println("</table>");
            }
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    %>
</div>

<footer>
    <div class="footer-text">
        &copy; 2025 Health Care Hospital Helpdesk | Contact: healthcarehospitalhelpdesk@gmail.com | Phone: 081 2555 255
    </div>
</footer>

</body>
</html>
