<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Submit Inquiry</title>
  <link rel="stylesheet" href="submitInquiry.css" />
  <!-- FontAwesome for icons, optional -->
  <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
</head>
<body>

<!-- Navigation Bar -->
<header>
  <div class="container header-container">
    <div class="logo">
      <img src="https://via.placeholder.com/50" alt="Logo">
      <h1>My Portal</h1>
    </div>
    <nav>
      <ul>
        <li><a href="home.jsp">Dashboard</a></li>
        <li><a href="edit-profile.jsp">Edit Profile</a></li>
        <li><a href="submitInquiry.jsp" class="active">Submit Inquiry</a></li>
        <li><a href="view-reply.jsp">View Reply</a></li>
        <li><a href="logout.jsp">Logout</a></li>
      </ul>
    </nav>
  </div>
</header>

<!-- Inquiry Section -->
<section class="inquiry-section">
  <div class="container">
    <h2 class="inquiry-heading">Submit an Inquiry</h2>
    <p class="inquiry-subtext">We’d love to hear from you. Fill out the form below and we’ll get back to you shortly.</p>

    <form method="post" action="AddCustomerInquiry" class="inquiry-form" id="inquiryForm">
      <div class="form-group">
        <label for="inquiry">Your Inquiry</label>
        <textarea id="inquiry" name="inquiry" rows="6" placeholder="Type your message here..." required></textarea>
      </div>

      <div class="form-group">
        <label for="email">Email Address</label>
        <input type="email" id="email" name="email" placeholder="you@example.com" required>
      </div>

      <div class="form-group">
        <label for="phone">Phone Number</label>
        <input type="tel" id="phone" name="phone" placeholder="07XXXXXXXX">
      </div>

      <button type="submit" class="btn-submit" >Submit Inquiry</button>
    </form>
  </div>
</section>

<script src="submitInquiry.js"></script>
</body>
</html>
