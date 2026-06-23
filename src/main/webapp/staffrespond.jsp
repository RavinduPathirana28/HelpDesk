<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Inquiry Dashboard</title>
  <link rel="stylesheet" href="CSS/style.css" />
</head>
<body>
  <header>
    <h1>Staff Helpdesk Portal</h1>
    <nav>
      <a href="index.jsp">Home</a> 
      <a href="staffinquiry.jsp">Submit Inquiry</a>
      <a href="ReadSInquiry">Inquiry Dashboard</a>
    </nav>
  </header>

  <main>
    <section>
      <h2>Respond to Inquiries</h2>
      <div class="comment-thread">
        <c:choose>
          <c:when test="${not empty sinquiry}">
            <c:forEach var="inquiry" items="${sinquiry}">
              <div class="comment">
                <div class="comment-header">
                  <span class="comment-author">${inquiry.email}</span>
                  <span class="comment-date">[Add date field if available]</span>
                </div>
                <div class="comment-subject">
                  <strong>Subject: </strong>${inquiry.subject}
                </div>
                <div class="comment-body">
                  <p>${inquiry.message}</p>
                </div>
                <div class="comment-actions">
                  <button class="reply-button" onclick="toggleReplyForm(this)">Reply</button>
                </div>
                <form class="reply-form" action="/submit-response" method="POST" style="display: none;">
                  <input type="hidden" name="inquiry_id" value="${inquiry.IID}" />
                  <textarea name="response" placeholder="Type your response here..." required></textarea>
                  <button type="submit">Submit Response</button>
                </form>
                <div class="replies">
                  <!-- Dynamic replies would go here -->
                </div>
              </div>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <p>No inquiries found.</p>
          </c:otherwise>
        </c:choose>
      </div>
    </section>
  </main>

  <footer>
    <p>&copy; 2025 Helpdesk System</p>
  </footer>

  <script>
    function toggleReplyForm(button) {
      const form = button.parentElement.nextElementSibling;
      form.style.display = form.style.display === 'none' ? 'block' : 'none';
    }
  </script>
</body>
</html>
