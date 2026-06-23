<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Edit Profile</title>
  <link rel="stylesheet" href="CSS/profile.css">
</head>
<body>
  <div class="profile-container">
    <div class="profile-info">
      <form action="UpdateCustomer" method="post">
        <div class="name-row">
          <div class="info-block">
            <label for="fname">First Name</label>
            <input type="text" id="fname" name="fname" value="${param.firstname}" required>
          </div>
          <div class="info-block">
            <label for="lname">Last Name</label>
            <input type="text" id="lname" name="lname" value="${param.lastname}" required>
          </div>
        </div>

        <div class="info-block">
          <label for="email">Email</label>
          <input type="email" id="email" name="email" value="${param.email}" required>
        </div>

        <div class="info-block">
          <label for="phone">Phone</label>
          <input type="tel" id="phone" name="phone" value="${param.phone}" required>
        </div>

        <div class="info-block">
          <label for="address">Address</label>
          <input type="text" id="address" name="address" value="${param.address}" required>
        </div>

        <div class="btn-group">
          <button type="submit">Save Changes</button>
          <a href="Userhome.jsp"><button type="button">Cancel</button></a>
        </div>
      </form>
    </div>
  </div>
</body>
</html>
