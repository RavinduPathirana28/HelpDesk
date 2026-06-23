<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>City General Hospital - Help Desk</title>
    <link rel="stylesheet" href="home.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <style>
        .auth-buttons {
            display: flex;
            gap: 10px;
            align-items: center;
            margin-left: 20px;
        }

        .auth-buttons .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            text-decoration: none;
            color: white;
            font-weight: bold;
            background-color: #007BFF;
            transition: background-color 0.3s;
        }

        .auth-buttons .btn:hover {
            opacity: 0.9;
        }

        .login-btn {
            background-color: #28a745;
        }

        .signup-btn {
            background-color: #17a2b8;
        }

        header .container {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
        }

        nav ul {
            display: flex;
            list-style: none;
            gap: 20px;
            padding: 0;
        }

        nav ul li a {
            text-decoration: none;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <header>
        <div class="container">
            <div class="logo">
                <img src="/helpdesk-logo-hd.png" alt="Description of image">
                <h1>City General Hospital</h1>
            </div>
            <nav>
                <ul>
                    <li><a href="/help desk/home.html" >Home</a></li>
                    <li><a href="#">Services</a></li>
                    <li><a href="#">Doctors</a></li>
                    <li><a href="#">Appointments</a></li>
                    <li><a href="/help desk/contact.html">Contact</a></li>
                </ul>
            </nav>
            <div class="auth-buttons">
                <a href="logIn.jsp" class="btn login-btn">Login</a>
                <a href="register.jsp" class="btn signup-btn">Sign Up</a>
            </div>
            <div class="emergency">
                <i class="fas fa-phone-alt"></i>
                <span>Emergency: 911</span>
            </div>
        </div>
    </header>

    <main>
        <section class="hero">
            <div class="container">
                <div class="hero-content">
                    <h2>Welcome to Our Help Desk</h2>
                    <p>How can we assist you today?</p>
                </div>
            </div>
        </section>

        <section class="quick-links">
            <div class="container">
                <h3>Quick Access</h3>
                <div class="links-grid">
                    <div class="link-card">
                        <i class="fas fa-calendar-check"></i>
                        <h4>Book Appointment</h4>
                        <p>Schedule with our specialists</p>
                    </div>
                    <div class="link-card">
                        <i class="fas fa-user-md"></i>
                        <h4>Find a Doctor</h4>
                        <p>Search our medical staff</p>
                    </div>
                    <div class="link-card">
                        <i class="fas fa-map-marker-alt"></i>
                        <h4>Locations</h4>
                        <p>Find our facilities</p>
                    </div>
                    <div class="link-card">
                        <i class="fas fa-file-medical"></i>
                        <h4>Medical Records</h4>
                        <p>Access your health information</p>
                    </div>
                    <div class="link-card">
                        <i class="fas fa-procedures"></i>
                        <h4>Services</h4>
                        <p>Explore our offerings</p>
                    </div>
                    <div class="link-card">
                        <i class="fas fa-question-circle"></i>
                        <h4>FAQs</h4>
                        <p>Get answers to common questions</p>
                    </div>
                </div>
            </div>
        </section>

        <section class="announcements">
            <div class="container">
                <h3>Announcements & Alerts</h3>
                <div class="alert-container">
                    <div class="alert important">
                        <i class="fas fa-exclamation-triangle"></i>
                        <p>COVID-19: Updated visitor policies now in effect. Masks required in all facilities.</p>
                    </div>
                    <div class="alert">
                        <i class="fas fa-info-circle"></i>
                        <p>New Cardiology Wing now open with state-of-the-art equipment.</p>
                    </div>
                    <div class="alert">
                        <i class="fas fa-calendar-alt"></i>
                        <p>Free health screening event on June 15th. Register now.</p>
                    </div>
                </div>
            </div>
        </section>

        <section class="live-assistance">
            <div class="container">
                <h3>Need Immediate Help?</h3>
                <div class="assistance-options">
                    <div class="option">
                        <i class="fas fa-comment-dots"></i>
                        <h4>Live Chat</h4>
                        <button class="btn-chat">Start Chat</button>
                    </div>
                    <div class="option">
                        <i class="fas fa-phone-volume"></i>
                        <h4>Call Center</h4>
                        <button class="btn-call">Call Now</button>
                    </div>
                    <div class="option">
                        <i class="fas fa-envelope"></i>
                        <h4>Email Us</h4>
                        <button class="btn-email">Send Message</button>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h4>About Us</h4>
                    <p>City General Hospital has been serving the community for over 50 years with exceptional healthcare services.</p>
                </div>
                <div class="footer-section">
                    <h4>Quick Links</h4>
                    <ul>
                        <li><a href="#">Patient Portal</a></li>
                        <li><a href="#">Billing</a></li>
                        <li><a href="#">Careers</a></li>
                        <li><a href="#">Volunteer</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h4>Contact</h4>
                    <p>123 Medical Center Drive<br>
                    Cityville, State 12345<br>
                    Phone: (555) 123-4567<br>
                    Email: info@citygeneral.org</p>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2023 City General Hospital. All rights reserved.</p>
                <div class="social-icons">
                    <a href="#"><i class="fab fa-facebook"></i></a>
                    <a href="#"><i class="fab fa-twitter"></i></a>
                    <a href="#"><i class="fab fa-instagram"></i></a>
                    <a href="#"><i class="fab fa-linkedin"></i></a>
                </div>
            </div>
        </div>
    </footer>

    <div class="chat-window hidden">
        <div class="chat-header">
            <h4>Live Help Chat</h4>
            <button class="close-chat"><i class="fas fa-times"></i></button>
        </div>
        <div class="chat-messages">
            <div class="message agent">
                <p>Hello! How can we help you today?</p>
            </div>
        </div>
        <div class="chat-input">
            <input type="text" placeholder="Type your message...">
            <button><i class="fas fa-paper-plane"></i></button>
        </div>
    </div>

    <script src="home.js"></script>
</body>
</html>
