<!DOCTYPE html>
<html>
<head>
    <meta charset='utf-8'>
    <meta http-equiv='X-UA-Compatible' content='IE=edge'>
    <title>Page Title</title>
    <meta name='viewport' content='width=device-width, initial-scale=1'>
    <link rel='stylesheet' type='text/css' media='screen' href='footer.css'>
      <link rel='stylesheet' type='text/css' media='screen' href='style.css'>
       <link rel='stylesheet' type='text/css' media='screen' href='css/Contact.css'>
    <script src='main.js'></script>
</head>
<style>
  
  

</style>
<body>
   <!-- Navigation Bar -->
    <nav class="nav">
        <div class="nav-center">
          <i class="uil uil-bars navOpenBtn"></i>
          <a href="ClearTour_Home.jsp" class="logo">ClearTours</a>
          <ul class="nav-links">
            <i class="uil uil-times navCloseBtn"></i>
           
            <li><a href="ClearTour_Home.jsp">Home</a></li>
            <li><a href="booking.jsp">Tours</a></li>
            <li><a href="Aboutus.jsp">About Us</a></li>
          <li><a href="ContactUs.jsp">Contact</a></li>
          </ul>
        </div>
        <div class="nav-right">
          <div class="search-container">
            <i class="uil uil-search search-icon" id="searchIcon"></i>
            <div class="search-box">
              <i class="uil uil-search search-icon"></i>
              <input type="text" placeholder="Search Places..." />
            </div>
          </div>
          <div class="auth-buttons">
            <a href="LoginNewjsp.jsp" class="auth-btn signin-btn">
              <i class="uil uil-user"></i> Sign In
            </a>
            <a href="registration.jsp" class="auth-btn signup-btn">
              <i class="uil uil-user-plus"></i> Sign Up
            </a>
            <!-- New Book Now Button -->
            <a href="booking.jsp" class="book-now-btn">
              <i class="uil uil-calendar-alt"></i> Book Now
            </a>
          </div>
        </div>
      </nav>
    <div class="container">
        <!-- Contact Us Section -->
        <div class="contact-us">
            <!-- Contact Information Section -->
            <div class="contact-info">
                <h3>Contact Information</h3>
                <p>Got a question? You might find the answer in our Contact center. Otherwise , see all the ways you can speak to our team below .</p>
                <div class="contact-item">
                    <span>📍</span>
                    <p>169/11, main street,Mavanella</p>
                </div>
                <div class="contact-item">
                    <span>📞</span>
                    <p>076-257-8974</p>
                </div>
                <div class="contact-item">
                    <span>✉️</span>
                    <p>ClearTours25@gmail.com</p>
                </div>
            </div>

            <!-- Form Section -->
            <div class="form-section">
                <h3>Send Message</h3>
                <form>
                    <input type="text" name="full-name" placeholder="Full Name" required>
                    <input type="email" name="email" placeholder="Email" required>
                    <textarea name="message" placeholder="Type your Message..." required></textarea>
                    <button type="submit">Send</button>
                </form>
            </div>
        </div>

        <!-- Get Help Section -->
         <div class="container">
        <!-- Get Help Section -->
        <div class="get-help">
            <h3>Need Help with Something?</h3>
            <p>Get Help...</p>

            <!-- Cards Layout -->
            <div class="get-help-cards">
                <div class="help-card">
                    <strong>How to register?</strong>
                    <p>Click on the register button, fill out the form, submit, wait for validation, and you'll receive your credentials to log in.</p>
                </div>

                <div class="help-card">
                    <strong>How to book an Appointment?</strong>
                    <p>Go to the patient dashboard, click on "Book Appointment", select a vaccination center, choose date/time, and submit the form.</p>
                </div>

                <div class="help-card">
                    <strong>How to Reschedule an Appointment?</strong>
                    <p>Log in, go to "My Appointments", select an appointment to reschedule, choose a new time, confirm, and receive a confirmation message.</p>
                </div>

                <div class="help-card">
                    <strong>How to Select a vaccine?</strong>
                    <p>Log in to the portal, go to the "Book Vaccine" section, select the preferred vaccine, choose an appointment time, and confirm.</p>
                </div>

                <div class="help-card">
                    <strong>How to signup?</strong>
                    <p>Click on the register button, fill out the form, submit, wait for validation, and you'll receive your credentials to log in.</p>
                </div>
            </div>
        </div>
    </div>

        <!-- Floating Action Button -->
        <button class="fab-btn" id="fabButton">+</button>
    </div>

    <script>
        // Toggle query form visibility
        document.getElementById("fabButton").addEventListener("click", function() {
            document.querySelector(".form-section").scrollIntoView({ behavior: 'smooth' });
        });
    </script>
     <!-- Footer Section -->
<footer class="footer">
    <div class="footer-container">
      <!-- Company Info -->
      <div class="footer-column company-info">
        <h3 class="footer-heading">ClearTours</h3>
        <p class="company-description">
          Discover the world with our expert-guided tours. Creating unforgettable travel experiences since 2020.
        </p>
        
        <div class="contact-item">
          <span class="contact-icon">
            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="20" height="16" x="2" y="4" rx="2"/><path d="m22 7-8.97 5.7a1.94 1.94 0 0 1-2.06 0L2 7"/></svg>
          </span>
          <a href="mailto:tours@dearsrilanka.com">ClearTours2000@gmail.com</a>
        </div>
        
        <div class="contact-item">
          <span class="contact-icon">
            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path></svg>
          </span>
          <a href="tel:+94772578974">+94 77 602 5212</a>
        </div>
        
        <div class="contact-item">
          <span class="contact-icon">
            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="10" r="3"/><path d="M12 2a8 8 0 0 0-8 8c0 1.892.402 3.13 1.5 4.5L12 22l6.5-7.5c1.098-1.37 1.5-2.608 1.5-4.5a8 8 0 0 0-8-8z"/></svg>
          </span>
          <p>169/11, main street,Mavanella</p>
        </div>
      </div>
      
      <!-- Quick Links -->
      <div class="footer-column">
        <h3 class="footer-heading">Quick Links</h3>
        <ul class="footer-links">
          <li><a href="#">Wildlife Tours</a></li>
          <li><a href="#">Custom Tours</a></li>
          <li><a href="#">Destinations</a></li>
          <li><a href="#">Contact</a></li>
        </ul>
      </div>
      
      <!-- Popular Tours -->
      <div class="footer-column">
        <h3 class="footer-heading">Popular Tours</h3>
        <ul class="footer-links">
          <li><a href="#">City Explorer</a></li>
          <li><a href="#">Mountain Tours</a></li>
          <li><a href="#">Cultural Tours</a></li>
          <li><a href="#">Beach Tours</a></li>
        </ul>
      </div>
      
      <!-- Social and Ratings -->
      <div class="footer-column social-column">
        <div class="social-icons">
          <a href="#" class="social-icon facebook">
            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="currentColor"><path d="M18 2h-3a5 5 0 0 0-5 5v3H7v4h3v8h4v-8h3l1-4h-4V7a1 1 0 0 1 1-1h3z"></path></svg>
          </a>
          <a href="#" class="social-icon instagram">
            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="currentColor"><rect x="2" y="2" width="20" height="20" rx="5" ry="5"></rect><path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"></path><line x1="17.5" y1="6.5" x2="17.51" y2="6.5"></line></svg>
          </a>
          <a href="#" class="social-icon twitter">
            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="currentColor"><path d="M23 3a10.9 10.9 0 0 1-3.14 1.53 4.48 4.48 0 0 0-7.86 3v1A10.66 10.66 0 0 1 3 4s-4 9 5 13a11.64 11.64 0 0 1-7 2c9 5 20 0 20-11.5a4.5 4.5 0 0 0-.08-.83A7.72 7.72 0 0 0 23 3z"></path></svg>
          </a>
        </div>
        
       
          </a>
        </div>
      </div>
    </div>
    
    <!-- Copyright Bar -->
    <div class="copyright-bar">
      <div class="copyright-container">
        <p>© 2025 Clear Tours. All rights reserved.</p>
      
      </div>
    </div>
  </footer>

</body>
</html>