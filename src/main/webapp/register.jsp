<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>


  <meta charset="UTF-8">
  <title>Hotel Manager Registration</title>
  <link rel="stylesheet" href="CSS/register.css">
  <script src="js/register.js" defer></script>
</head>
<body>
  <div class="form-container">
    <h2>Hotel Manager Registration</h2>
    <form action="AddNewUser" method="post" onsubmit="return validatePassword()">
    
    
      <div class="name-group">
        <div>
          <label for="fname">First Name</label>
          <input type="text" id="fname" name="fname" required>
        </div>
        <div>
          <label for="lname">Last Name</label>
          <input type="text" id="lname" name="lname" required>
        </div>
      </div>

      <label for="email">Email Address</label>
      <input type="email" id="email" name="email" required>

      <label for="phone">Telephone Number</label>
      <input type="tel" id="phone" name="phone" required>

      <label for="password">Password</label>
      <input type="password" id="password" name="password" required>

      <label for="confirmPassword">Confirm Password</label>
<div class="input-with-icon">
  <input type="password" id="confirmPassword" name="confirmPassword" required>
  <span id="error-icon" class="error-icon" title="Passwords do not match">❗</span>
</div>
<small id="error-msg" class="error-text">Passwords do not match.</small>

      <label for="address">Address</label>
      <input type="text" id="address" name="address" required>

      <button type="submit">Register</button>
    </form>
  </div>
</body>
</html>
