<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Find a Doctor - City General Hospital</title>
  <link rel="stylesheet" href="home.css" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"/>
  <style>
    body {
      font-family: Arial, sans-serif;
      margin: 0;
    }

    header, footer {
      background-color: #007BFF;
      color: white;
      padding: 1em;
    }

    header a, footer a {
      color: white;
      text-decoration: none;
      font-weight: bold;
    }

    .container {
      max-width: 1200px;
      margin: auto;
      padding: 20px;
    }

    h2 {
      text-align: center;
      margin-bottom: 20px;
    }

    .search-box {
      text-align: center;
      margin-bottom: 30px;
    }

    .search-box input {
      width: 60%;
      padding: 10px;
      border: 1px solid #ccc;
      border-radius: 5px;
    }

    .doctor-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
      gap: 20px;
    }

    .doctor-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 15px;
      box-shadow: 0 2px 5px rgba(0,0,0,0.1);
      background-color: #fff;
    }

    .doctor-card h3 {
      margin-top: 0;
    }

    .doctor-card i {
      font-size: 40px;
      color: #007BFF;
    }

    .back-link {
      display: inline-block;
      margin-bottom: 15px;
      font-size: 16px;
    }
  </style>
</head>
<body>

  <header>
    <div class="container">
      <a href="home.html" class="back-link"><i class="fas fa-arrow-left"></i> Back to Home</a>
      <h1>Find a Doctor</h1>
    </div>
  </header>

  <main>
    <div class="container">
      <h2>Meet Our Medical Experts</h2>

      <div class="search-box">
        <input type="text" placeholder="Search by name or specialty...">
      </div>

      <div class="doctor-grid">
        <div class="doctor-card">
          <i class="fas fa-user-md"></i>
          <h3>Dr. Jane Smith</h3>
          <p><strong>Cardiologist</strong></p>
          <p>Expert in heart diseases and advanced cardiac procedures.</p>
        </div>

        <div class="doctor-card">
          <i class="fas fa-user-md"></i>
          <h3>Dr. John Doe</h3>
          <p><strong>Orthopedic Surgeon</strong></p>
          <p>Specializes in bone, joint, and spine surgery.</p>
        </div>

        <div class="doctor-card">
          <i class="fas fa-user-md"></i>
          <h3>Dr. Emily Davis</h3>
          <p><strong>Pediatrician</strong></p>
          <p>Providing compassionate care for infants and children.</p>
        </div>

        <div class="doctor-card">
          <i class="fas fa-user-md"></i>
          <h3>Dr. Ahmed Khan</h3>
          <p><strong>Dermatologist</strong></p>
          <p>Treatment for skin conditions and cosmetic dermatology.</p>
        </div>

        <div class="doctor-card">
          <i class="fas fa-user-md"></i>
          <h3>Dr. Sophia Lee</h3>
          <p><strong>Neurologist</strong></p>
          <p>Expert in neurological disorders and brain health.</p>
        </div>
      </div>
    </div>
  </main>

  <footer>
    <div class="container">
      <p>&copy; 2023 City General Hospital. All rights reserved.</p>
    </div>
  </footer>

</body>
</html>
