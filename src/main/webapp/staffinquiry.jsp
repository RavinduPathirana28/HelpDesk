<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Submit Inquiry</title>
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
      <h2>Submit New Inquiry</h2>
      <form action="AddNewSInquiry" method="POST">
      
      	<label for="email">E-mail:</label>
        <input type="text" id="email" name="email" required />
        
        <label for="subject">Subject:</label>
        <input type="text" id="subject" name="subject" required />

        <label for="message">Message:</label>
        <textarea id="message" name="message" required></textarea>

        <button type="submit">Submit Inquiry</button>
      </form>
    </section>
  </main>
  <footer>
    <p>&copy; 2025 Helpdesk System</p>
  </footer>
</body>
</html>