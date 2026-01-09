<!DOCTYPE html>
<html>
<head>
    <meta charset='utf-8'>
    <meta http-equiv='X-UA-Compatible' content='IE=edge'>
    <title>Clear Tour-AboutUs</title>
    <meta name='viewport' content='width=device-width, initial-scale=1'>
    <link rel='stylesheet' type='text/css' media='screen' href='footer.css'>
      <link rel='stylesheet' type='text/css' media='screen' href='style.css'>
    <script src='main.js'></script>
</head>
<style>
  


/* About Us Section */
.about-section {
    background-color: #f5f7fa;
    padding: 60px 80px;
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    box-shadow: 0 4px 30px rgba(0, 0, 0, 0.05);
    border-radius: 10px;
}

.about-section h2 {
    font-size: 3rem;
    margin-bottom: 30px;
    color: var(--primary-color);
    font-weight: 600;
    letter-spacing: 0.5px;
}

/* Section Styling */
.section-container {
    display: flex;
    flex-direction: row;
    align-items: center;
    justify-content: center;
    margin-top: 60px;
    margin-bottom: 60px;
    gap: 40px;
}

.section-container img {
    width: 100%;
    max-width: 550px;
    margin: 0 30px;
    border-radius: 20px;
    box-shadow: 0 6px 40px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s ease-in-out;
}

.section-container img:hover {
    transform: scale(1.05);
}

.section-content {
    flex: 1;
    text-align: left;
    padding-right: 20px;
}

.section-content h3 {
    font-size: 2rem;
    color: var(--dark-color);
    margin-top: 20px;
    font-weight: 500;
}

.section-content p {
    font-size: 1.1rem;
    line-height: 1.8;
    color: #333;
    margin-bottom: 20px;
    font-weight: 300;
}

.about-list {
    list-style-type: none;
    margin: 10px;
    padding: 0;
    font-size: 1.1rem;
    color: #555;
    line-height: 1.8;
}

.about-list li {
    margin-bottom: 15px;
    padding-left: 25px;
    position: relative;
    font-weight: 400;
    color: #333;
    transition: color 0.3s ease;
}

.about-list li:hover {
    color: var(--primary-color);
}

.about-list li::before {
   /* You can use a checkmark symbol */
    position: absolute;
    left: 0;
    top: 0;
    color: var(--primary-color);
    font-size: 1.5rem;
    line-height: 1.2;
}


.thankyou {
    font-size: 1.4rem;
    font-weight: 500;
    color: var(--primary-color);
    margin-top: 50px;
    text-transform: uppercase;
    letter-spacing: 2px;
}

#loadingOverlay {
    position: fixed;
    top: 0; left: 0; right: 0; bottom: 0;
    background: rgba(255,255,255,0.95);
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 9999;
    transition: opacity 0.3s ease;
  }
  #loadingOverlay.hidden {
    opacity: 0;
    pointer-events: none;
  }
  .loader {
    display: flex;
    gap: 12px;
  }
  .loader span {
    display: block;
    width: 16px;
    height: 16px;
    background: linear-gradient(135deg, #1A2980, #26D0CE);
    border-radius: 50%;
    animation: bounce 0.6s infinite ease-in-out;
  }
  .loader span:nth-child(2) {
    animation-delay: 0.2s;
  }
  .loader span:nth-child(3) {
    animation-delay: 0.4s;
  }
  @keyframes bounce {
    0%, 80%, 100% {
      transform: scale(0);
      opacity: 0.3;
    }
    40% {
      transform: scale(1);
      opacity: 1;
    }
  }


</style>
<body>
<!-- Loading overlay -->
		<div id="loadingOverlay">
		  <div class="loader">
		    <span></span>
		    <span></span>
		    <span></span>
		  </div>
		</div>
		<script>
  window.addEventListener('load', () => {
    const overlay = document.getElementById('loadingOverlay');
    overlay.classList.add('hidden');
    setTimeout(() => overlay.style.display = 'none', 300);
  });
</script>
    <!-- Navigation Section -->
     <div>
    <nav class="nav">
        <div class="nav-center">
            <i class="uil uil-bars navOpenBtn"></i>
            <a href="#" class="logo">ClearTours</a>
            <ul class="nav-links">
                <i class="uil uil-times navCloseBtn"></i>
                <li><a href="#">Home</a></li>
                
                <li><a href="#">Tours</a></li>
                <li><a href="Aboutus.jsp">About Us</a></li>
                <li><a href="ContactUs.jsp">Contact</a></li>
            </ul>
        </div>

        <div class="nav-right">
            <div class="search-container">
                <i class="uil uil-search search-icon" id="searchIcon"></i>
                <div class="search-box">
                    <input type="text" placeholder="Search Places..." />
                </div>
            </div>

            <div class="nav-right">
        <a href="logout" class="auth-btn signup-btn">
          <i class="uil uil-user-plus"></i>
          Log Out
        </a>
      </div>
        </div>
    </nav>
</div>
  <!-- About Us Section -->
    <section class="about-section">
        <h2>Welcome to ClearTours</h2>

        <!-- Welcome Section -->
        <div class="section-container">
            <img src="about-us-page-animate.svg" alt="Team of Travel Experts" />
            <div class="section-content">
                <h3>A Team of Travel Experts and Innovators</h3>
                <p>ClearTours was founded by a passionate team of travel experts, developers, and customer service professionals who realized the need for a comprehensive, easy-to-use platform for booking and managing tours. Our platform connects tourists with trusted tour guides, offering personalized experiences and tailored packages.</p>
            </div>
        </div>

        <!-- What We Offer Section -->
        <div class="section-container">
            <div class="section-content">
                <h3>What We Offer</h3>
                <ul class="about-list">
                    <li>Easy Tour Booking and Customization</li>
                    <li>Access to Expert Tour Guides</li>
                    <li>Real-Time Tour Guide Location Tracking</li>
                    <li>Special Requests for Personalization</li>
                    <li>Secure and Easy Package Delivery</li>
                </ul>
            </div>
            <img src="finding-brilliant-ideas-animate.svg" alt="What We Offer" />
        </div>

        <!-- Our Vision Section -->
        <div class="section-container">
            <img src="multi-device-targeting-animate.svg" alt="Our Vision" />
            <div class="section-content">
                <h3>Our Vision</h3>
                <p><b>Our vision is to revolutionize the way people travel by providing them with the best tools and support to make their journeys unforgettable. By integrating technology with human touch, we aim to create a seamless and enriching travel experience for tourists worldwide.</b></p>
            </div>
        </div>

        <p class="thankyou">Thank you for choosing ClearTours. Let's embark on a journey of a lifetime!</p>
    </section>

    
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