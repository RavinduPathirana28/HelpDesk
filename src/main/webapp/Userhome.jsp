<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Calendar" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>User Home</title>
  <link rel="stylesheet" href="Userhome.css">
</head>
<c:set var="user" value="${userdetails}"/>

<body>


<header>
  <div class="container">
    <div class="logo">
      <img src="https://via.placeholder.com/50" alt="Logo">
      <h1>My Portal</h1>
    </div>
    <nav>
      <ul>
        <li><a href="home.jsp" class="active">Dashboard</a></li>
        <li><a href="edit-profile.jsp">Edit Profile</a></li>
        <li><a href="submitInquiry.jsp">Submit Inquiry</a></li>
        <li><a href="view-reply.jsp">View Reply</a></li>
        <li><a href="logout.jsp">Logout</a></li>
      </ul>
    </nav>
  </div>
</header>


<section class="quick-links">
  <div class="container">
    
    <p style="text-align: center; margin-bottom: 40px; color: var(--dark-color); font-size: 1.1rem;">
      Welcome to your dashboard.
    </p>


    <div class="link-card" onclick="document.getElementById('profileForm').submit();">
  <i class="fas fa-user-edit"></i>
  <h4>Edit Profile</h4>
  <form id="profileForm" action="UserInfo" method="post" style="display: none;">
    <input type="hidden" name="email" value="${user.email}">
  </form>
  <p>Update your personal information</p>
</div>
        
      </div>

      <div class="link-card" onclick="location.href='submitInquiry.jsp'">
        <i class="fas fa-paper-plane"></i>
        <h4>Submit Inquiry</h4>
        <p>Send us your questions or concerns</p>
      </div>

      <div class="link-card" onclick="location.href='customerviewInquiry.jsp'">
        <i class="fas fa-inbox"></i>
        <h4>View Reply</h4>
        <form id="profileForm" action="UserInfo" method="post" style="display: none;">
    <input type="hidden" name="email" value="${user.email}">
  </form>
        <p>Check responses to your inquiries</p>
      </div>
   
</section>


<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>

</body>
</html>
