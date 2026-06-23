<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Helpdesk Agent Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body { margin: 0; font-family: Arial, sans-serif; background-color: #f4f6f8; }
        header { background-color: #2f4050; color: white; padding: 10px 20px; display: flex; align-items: center; justify-content: space-between; }
        header h1 { font-size: 20px; margin: 0; }
        nav a { color: white; margin-left: 15px; text-decoration: none; }
        nav a:hover { text-decoration: underline; }
        .main { padding: 20px; }
        .tiles { display: flex; gap: 20px; margin-bottom: 30px; }
        .tile-link { text-decoration: none; flex: 1; }
        .tile { background-color: white; padding: 20px; text-align: center; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); transition: transform 0.2s; }
        .tile:hover { transform: scale(1.05); }
        .tile i { font-size: 40px; margin-bottom: 10px; }
        .tile.issue { background-color: #f44336; color: white; }
        .tile.new { background-color: #4caf50; color: white; }
        .tile.solution { background-color: #2196f3; color: white; }
        .sections { display: flex; gap: 20px; }
        .section { flex: 1; background-color: white; padding: 15px; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        footer { margin-top: 40px; background-color: #2f4050; color: white; text-align: center; padding: 10px; font-size: 12px; }
    </style>
</head>
<body>

<header>
    <h1><i class="fas fa-hospital"></i> Health Care Hospital Helpdesk</h1>
    <nav>
        <a href="AdminDashboard.jsp">Dashboard</a>
        <a href="viewInquiries.jsp">View Inquiries</a>
        <a href="prioritizeInquiry.jsp">Prioritize</a>
        <a href="profile.jsp">Profile</a>
        <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </nav>
</header>

<div class="main">
    <div class="tiles">
        <a class="tile-link" href="prioritizeInquiry.jsp">
            <div class="tile issue">
                <i class="fas fa-exclamation-circle"></i>
                <h3>Prioritize</h3>
                <p>Manage all incoming issues</p>
            </div>
        </a>
        <a class="tile-link" href="viewInquiries.jsp">
            <div class="tile new">
                <i class="fas fa-plus-circle"></i>
                <h3>New Inquiry</h3>
                <p>Create and track new inquiries</p>
            </div>
        </a>
      <!--   <a class="tile-link" href="https://www.who.int/">
            <div class="tile solution">
                <i class="fas fa-lightbulb"></i>
                <h3>Help</h3>
                <p>View knowledge base solutions</p>
            </div>
        </a>--> 
    </div>

    <div class="sections">
        <div class="section">
            <h3>Emergency Contact Numbers</h3>
            <ul>
                <li>Ambulance      :-911 </li>
                <li>Pharmacy       :- 081 - 111 2222</li>
                <li>Emergency Unit :-099 </li>
                <li>Call center    :- 081- 4444 222</li>
            </ul>
        </div>
        <div class="section">
            <h3>Information</h3>
            <p>Address: <strong>Health Care Hospital , 05 Road ,Colombo</strong></p>
            <p>Emergency Hotline :<strong>777</strong></p>
            <p>Operating Hours: <strong> 8 AM – 10 PM</strong></p>
            <p><strong>Helpdesk Supervisor:</strong> Ms.Nadun Samaranayaka</p>
        </div>
    </div>
</div>

<footer>
    &copy; 2025 Health Care Hospital Helpdesk | Contact: healthcarehospitalhelpdesk@gmail.com | Phone: 081 2555 255 
</footer>

</body>
</html>
