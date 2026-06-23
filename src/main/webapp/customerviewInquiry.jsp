<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Your Inquiries and Replies</title>
  <link rel="stylesheet" href="CSS/customerviewInquiry.css" />
</head>
<body>

<header>
  <!-- Your navigation bar here -->
</header>

<section class="inquiry-section">
  <div class="container">
    <h2>Your Inquiries and Replies</h2>
    <p>Below are all your inquiries and their replies.</p>

    <c:choose>
      <c:when test="${not empty inquiryList}">
        <c:forEach var="inq" items="${inquiryList}">
          <div class="inquiry-block" style="margin-bottom: 30px;">
            <h3>Inquiry:</h3>
            <textarea rows="5" readonly style="width:100%;"><c:out value="${inq.inquiry}" default="" /></textarea>

            <h3>Reply:</h3>
            <textarea rows="5" readonly style="width:100%;">
<c:choose>
  <c:when test="${not empty inq.reply}">
    <c:out value="${inq.reply}" />
  </c:when>
  <c:otherwise>
    Awaiting for response ...
  </c:otherwise>
</c:choose>
            </textarea>
          </div>
        </c:forEach>
      </c:when>
      <c:otherwise>
        <p>No inquiries found for your account.</p>
      </c:otherwise>
    </c:choose>
  </div>
</section>

</body>
</html>
