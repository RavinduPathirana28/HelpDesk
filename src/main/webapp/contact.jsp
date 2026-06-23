<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - City General Hospital</title>
    <link rel="stylesheet" href="home.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <style>
        body {
            font-family: Arial, sans-serif;
        }

        .contact-section {
            padding: 40px 0;
        }

        .contact-container {
            max-width: 1200px;
            margin: auto;
            display: flex;
            flex-wrap: wrap;
            gap: 40px;
        }

        .contact-info, .contact-form {
            flex: 1 1 45%;
        }

        .contact-info h2, .contact-form h2 {
            margin-bottom: 20px;
            color: #007BFF;
        }

        .contact-info p {
            margin: 10px 0;
            line-height: 1.6;
        }

        .contact-info i {
            color: #007BFF;
            margin-right: 10px;
        }

        .contact-form form {
            display: flex;
            flex-direction: column;
        }

        .contact-form input, 
        .contact-form textarea {
            padding: 10px;
            margin: 10px 0;
            border-radius: 4px;
            border: 1px solid #ccc;
            resize: vertical;
        }

        .contact-form button {
            padding: 10px;
            background-color: #007BFF;
            color: white;
            border: none;
            border-radius: 4px;
            font-weight: bold;
            cursor: pointer;
        }

        .contact-form button:hover {
            background-color: #0056b3;
        }

        .map-container {
            margin-top: 30px;
        }

        iframe {
            width: 100%;
            height: 300px;
            border: 0;
        }
    </style>
</head>
<body>

    <header>
        <div class="container">
            <div class="logo">
                <img src="/helpdesk-logo-hd.png" alt="Hospital Logo">
                <h1>City General Hospital</h1>
            </div>
            <nav>
                <ul>
                    <li><a href="/help desk/home.html">Home</a></li>
                    <li><a href="#">Services</a></li>
                    <li><a href="#">Doctors</a></li>
                    <li><a href="#">Appointments</a></li>
                    <li><a href="/help desk/contact.html" >Contact</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <section class="contact-section">
        <div class="container">
            <h2>Contact Our Help Desk</h2>
            <div class="contact-container">
                <div class="contact-info">
                    <h2>Get in Touch</h2>
                    <p><i class="fas fa-map-marker-alt"></i> 123 Medical Center Drive, Cityville, State 12345</p>
                    <p><i class="fas fa-phone-alt"></i> (555) 123-4567</p>
                    <p><i class="fas fa-envelope"></i> helpdesk@citygeneral.org</p>
                    <p><i class="fas fa-clock"></i> Mon - Fri: 8:00 AM - 6:00 PM</p>
                </div>

                <div class="contact-form">
                    <h2>Send a Message</h2>
                    <form>
                        <input type="text" name="name" placeholder="Your Name" required>
                        <input type="email" name="email" placeholder="Your Email" required>
                        <input type="text" name="subject" placeholder="Subject" required>
                        <textarea name="message" rows="5" placeholder="Your Message" required></textarea>
                        <button type="submit">Send Message</button>
                    </form>
                </div>
            </div>

            <div class="map-container">
                <h3>Our Location</h3>
                <iframe 
                    src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3153.019291532853!2d-122.42121348468129!3d37.77928187975705!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x8085808b0f40a57d%3A0x6a0e6dc1ffb5c9f1!2sMedical%20Center!5e0!3m2!1sen!2sus!4v1600000000000"
                    allowfullscreen=""
                    loading="lazy">
                </iframe>
            </div>
        </div>
    </section>

    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h4>About Us</h4>
                    <p>City General Hospital provides top-notch medical care to the community for over 50 years.</p>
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
                    <h4>Follow Us</h4>
                    <div class="social-icons">
                        <a href="#"><i class="fab fa-facebook"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-linkedin"></i></a>
                    </div>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2023 City General Hospital. All rights reserved.</p>
            </div>
        </div>
    </footer>

</body>
</html>
