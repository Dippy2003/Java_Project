
<!DOCTYPE html>


<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
   <title>Login & Signup Form</title>
   <link rel="stylesheet" href="style.css" /><link rel="stylesheet" href="footer.css" />
   <link rel="stylesheet" href="style.css" /><link rel="stylesheet" href="css/LoginNew.css" />
   
    <style>
 
 
  .cancel-btn {
  padding: 8px 16px;
  background-color: #d9534f; 
  color: white;
  border: 2px solid #d9534f;
  border-radius: 6px;
  font-weight: 600;
  font-size: 1rem;
  cursor: pointer;
  transition: background-color 0.25s ease, border-color 0.25s ease;
  display: inline-flex;
  align-items: center;
  gap: 6px;
}

.cancel-btn:hover {
  background-color: #b24040; 
  border-color: #b24040;
  color: white; 
}

.cancel-btn i {
  font-size: 1.1em;
}

</style>
  </head>
   <body>
  <div id="loadingOverlay">
  <div class="loader">
    <span></span>
    <span></span>
    <span></span>
  </div>
</div>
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
          
          <div class="auth-buttons">
          <button type="button" class="cancel-btn" onclick="window.location.href='ClearTour_Home.jsp'">
              <i class="uil uil-times"></i> Go Back
          </button>
           
          </div>
        </div>
      </nav>

    
    
    <section class="wrapper">
      <div class="form signup">
        <header>Customer Login</header>
        <form action="LoginUserServlet" method="post">
          <div class="input-box">
            <input type="text" name="userId" placeholder="Username" required>
          </div>
          <div class="input-box">
            <input type="password" name="password" placeholder="Password" required>
          </div>
          <div class="signin-link">
            <p>
              New User? <a href="registration.jsp"><b>Create an account</b></a>
            </p>
          </div>
          <input type="submit" name="submit" value="Login">
        </form>
      </div>

      <div class="form login">
        <header>Staff Login</header>
        <form action="StaffLoginServlet" method="POST">
          <div class="input-field">
            <label for="username">Username:</label>
            <input type="text" id="username" name="Staffusername" required>
          </div>
          <div class="input-field">
            <label for="password">Password:</label>
            <input type="password" id="password" name="Staffpassword" required>
          </div>
          <button type="submit" class="btn" style="height: 50px; width: 100%; background: linear-gradient(135deg, #1A2980, #26D0CE); color: #fff; border: none; border-radius: 8px; font-size: 16px; font-weight: 500; cursor: pointer; transition: all 0.3s ease;">Login</button>
        </form>
      </div>
    </section>

    <script>
      // Toggle the active class to switch between login forms
      const wrapper = document.querySelector(".wrapper");
      const signupHeader = document.querySelector(".signup header");
      const loginHeader = document.querySelector(".login header");
      
      loginHeader.addEventListener("click", () => {
        wrapper.classList.add("active");
      });
      
      signupHeader.addEventListener("click", () => {
        wrapper.classList.remove("active");
      });
      
      // Toggle search box on click
      const searchIcon = document.getElementById("searchIcon");
      const searchBox = document.querySelector(".search-box");
      
      searchIcon.addEventListener("click", () => {
        searchBox.style.display = searchBox.style.display === "block" ? "none" : "block";
      });
    </script>
    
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
  <script>
    window.addEventListener('load', () => {
      const overlay = document.getElementById('loadingOverlay');
      overlay.classList.add('hidden');
      setTimeout(() => overlay.style.display = 'none', 300);
    });
  </script>
  </body>
</html>