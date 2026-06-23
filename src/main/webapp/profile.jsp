<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Calendar" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>User Profile</title>
  <link rel="stylesheet" href="CSS/profile.css">
</head>
<c:set var="user" value="${userdetails}"/>
<body>

  <div class="profile-container">
  <form class="profile-info" method="post" action="updateProfile.jsp">
    <div class="name-row">
      <div class="info-block">
        <label for="firstName">First Name</label>
        <input type="text" id="firstName" name="firstname" value="${user.firstname}" readonly />
      </div>
      <div class="info-block">
        <label for="lastName">Last Name</label>
        <input type="text" id="lastName" name="lastname" value="${user.lastname}" readonly />
      </div>
    </div>

    <div class="info-block">
      <label for="email">Email</label>
      <input type="email" id="email" name="email" value="${user.email}" readonly />
    </div>

    <div class="info-block">
      <label for="phone">Phone</label>
      <input type="tel" id="phone" name="phone" value="${user.phone}" readonly />
    </div>

    <div class="info-block">
      <label for="address">Address</label>
      <input type="text" id="address" name="address" value="${user.address}" readonly />
    </div>

    <div class="btn-group">
      <button type="submit">Edit Profile</button>
      <button type="button" onclick="location.href='Userhome.jsp'">Home</button>
    </div>
  </form>
</div>


</body>
</html>