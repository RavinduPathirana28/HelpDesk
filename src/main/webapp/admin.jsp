<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Segoe+UI:wght@400;600&display=swap" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', sans-serif;
        background-color: #f5f7fa;
        color: #333;
    }

    .sidebar {
        width: 240px;
        height: 100vh;
        background-color: #2c3e50;
        position: fixed;
        top: 0;
        left: 0;
        padding: 20px 10px;
        box-shadow: 2px 0 5px rgba(0,0,0,0.1);
        color: white;
    }

    .sidebar h1 {
        margin: 0 0 30px;
        font-size: 20px;
        text-align: center;
        line-height: 1.4;
    }

    .sidebar a {
        display: block;
        color: white;
        padding: 12px 20px;
        text-decoration: none;
        margin-bottom: 10px;
        border-radius: 6px;
        transition: background-color 0.3s ease;
    }

    .sidebar a:hover {
        background-color: #1a252f;
    }

    .main-content {
        margin-left: 260px;
        padding: 30px;
    }

    .card {
        background: white;
        border-radius: 10px;
        padding: 25px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        margin-bottom: 30px;
    }

    h3 {
        margin-top: 0;
        color: #2c3e50;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    th, td {
        padding: 12px 15px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }

    th {
        background-color: #2c3e50;
        color: white;
        font-weight: 600;
    }

    tr:hover {
        background-color: #f5f5f5;
    }

    .action-btn {
        padding: 6px 12px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        margin-right: 5px;
        transition: background-color 0.3s;
    }

    .edit-btn {
        background-color: #3498db;
        color: white;
    }

    .delete-btn {
        background-color: #e74c3c;
        color: white;
    }

    .action-btn:hover {
        opacity: 0.9;
    }

    .add-btn {
        display: inline-block;
        margin-top: 20px;
        padding: 10px 15px;
        background-color: #2c3e50;
        color: white;
        text-decoration: none;
        border-radius: 4px;
        transition: background-color 0.3s;
    }

    .add-btn:hover {
        background-color: #1a252f;
    }

    .status-pending {
        color: #e67e22;
        font-weight: 600;
    }

    .status-resolved {
        color: #27ae60;
        font-weight: 600;
    }
</style>
<meta charset="UTF-8">
<title>Admin Panel</title>
</head>
<body>

<div class="sidebar">
    <h1>Admin Dashboard</h1>
    <a href="#users"><i class="fas fa-users"></i> Users</a>
    <a href="#staff"><i class="fas fa-user-tie"></i> Staff</a>
    <a href="#inquiries"><i class="fas fa-question-circle"></i> Inquiries</a>
    <a href="#"><i class="fas fa-sign-out-alt"></i> Logout</a>
</div>

<div class="main-content">
    <!-- Users Table -->
    <div class="card" id="users">
        <h3>User Details</h3>
        <table>
            <thead>
                <tr>
                    <th>User ID</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Email</th>
                    <th>Phone Number</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="user" items="${user}">
                    <tr>
                        <td>${user.UID}</td>
                        <td>${user.ufname}</td>
                        <td>${user.ulname}</td>
                        <td>${user.email}</td>
                        <td>${user.phone}</td>
                        <td>
                            <a href="CustomerUpdate.jsp?uid=${user.UID}&firstname=${user.ufname}&lastname=${user.ulname}&email=${user.email}&phone=${user.phone}">
                                <button class="action-btn edit-btn">
                                    <i class="fas fa-edit"></i> Edit
                                </button>
                            </a>
                            <form action="DeleteCustomer" method="post" onsubmit="confirmDelete(event, this);" style="display:inline;">
                                <input type="hidden" name="id" value="${user.UID}">
                                <button type="submit" class="action-btn delete-btn">
                                    <i class="fas fa-trash"></i> Delete
                                </button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        
    </div>

    <!-- Staff Table -->
    <div class="card" id="staff">
        <h3>Staff Details</h3>
        <table>
            <thead>
                <tr>
                    <th>Staff ID</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="stf" items="${staff}">
                    <tr>
                        <td>${stf.staffID}</td>
                        <td>${stf.sfname}</td>
                        <td>${stf.slname}</td>
                        <td>${stf.email}</td>
                        <td>${stf.role}</td>
                        <td>
                            <a href="updatestaff.jsp">
                                <button class="action-btn edit-btn">
                                    <i class="fas fa-edit"></i> Edit
                                </button>
                            </a>
                            <form action="DeleteStaff" method="post" onsubmit="confirmDelete(event, this);" style="display:inline;">
                                <input type="hidden" name="id" value="${stf.staffID}">
                                <button type="submit" class="action-btn delete-btn">
                                    <i class="fas fa-trash"></i> Delete
                                </button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        <a href="addstaff.jsp" class="add-btn">
            <i class="fas fa-plus"></i> Add New Staff
        </a>
    </div>

    <!-- Inquiries Table -->
    <div class="card" id="inquiries">
        <h3>Inquiries</h3>
        <table>
            <thead>
                <tr>
                    <th>Inquiry ID</th>
                    <th>Sender ID</th>
                    <th>Subject</th>
                    <th>Inquiry</th>
                    <th>Submitted Date</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <!-- Sample data - replace with actual JSTL when implemented -->
                <tr>
                    <td>INQ001</td>
                    <td>USER123</td>
                    <td>Account Issue</td>
                    <td>I can't login to my account...</td>
                    <td>2023-05-15</td>
                    <td class="status-pending">Pending</td>
                </tr>
                <tr>
                    <td>INQ002</td>
                    <td>USER456</td>
                    <td>Payment Question</td>
                    <td>How do I update my payment method?</td>
                    <td>2023-05-10</td>
                    <td class="status-resolved">Resolved</td>
                </tr>
                <!-- Add more rows as needed -->
            </tbody>
        </table>
    </div>
</div>

<script>
function confirmDelete(event, form) {
    event.preventDefault();
    Swal.fire({
        title: 'Are you sure?',
        text: "You won't be able to revert this!",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#d33',
        cancelButtonColor: '#3085d6',
        confirmButtonText: 'Yes, delete it!'
    }).then((result) => {
        if (result.isConfirmed) {
            form.submit();
        }
    });
}
</script>

</body>
</html>
