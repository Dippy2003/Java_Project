<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>ClearTours</title>
    <link
      rel="stylesheet"
      href="https://unicons.iconscout.com/release/v4.0.0/css/line.css"
    />
    <link rel="stylesheet" href="css/HomeCss.css" />
    <link rel="stylesheet" href="hero.css" />
    <link rel="stylesheet" href="footer.css" />
    <link rel="stylesheet" href="css/pop.css" />
    <script src="HomeScript.js" defer></script>
    
    
  </head>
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
    
    <!-- Hero Section -->
    <header class="hero">
      <div class="overlay"></div>
      <div class="hero-content">
        <h1>Ancient Temples & Culture</h1>
        <p>Plan Your Dream Trip Now</p>
        <p>Our travel experts are available 24/7 to help plan your perfect tour</p>
        <div class="buttons">
          <a href="tel:+94776025212" class="btn call">Call Us Now</a>
          <a href="http://Wa.me/+94762578974" class="btn whatsapp">Chat on WhatsApp</a>
        </div>
      </div>
      <div class="arrow">➡</div>
    </header>


   <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="com.booking.PackageDBUtil, com.booking.Package, java.util.List" %>

<%
    // Fetch packages from the database
    List<Package> packages = PackageDBUtil.getPackages();
    request.setAttribute("packages", packages);
%>

<section class="popular-destinations">
    <div class="container">
        <h2 class="section-title">Popular Destinations</h2>
        <p class="section-description">Discover our most sought-after tours and create memories that last a lifetime</p>
        
        <div class="destinations-grid">
            <c:forEach var="pkg" items="${packages}" varStatus="status">
                <div class="destination-card">
                    <img src="${pkg.imagePath1}" alt="${pkg.packageName}" class="destination-img">
                    <div class="destination-info">
                        <div class="rating">
                            ★ 4.9 <span>(128 reviews)</span>
                        </div>
                        <h3 class="destination-title">${pkg.packageName}</h3>
                        <div class="location">
                            <i class="uil uil-map-marker"></i>
                            ${pkg.destination}
                        </div>
                    </div>
                    <a href="package-details.jsp?id=${pkg.packageID}" class="view-details-btn">View Details</a>
                </div>
            </c:forEach>
        </div>
    </div>
</section>

    <!-- Tour Memories Section -->
<section class="tour-memories">
    <div class="container">
      <h2 class="section-title">Tour Memories</h2>
      <p class="section-description">Capturing beautiful moments with our wonderful guests from around the world</p>
      
      <div class="memories-grid">
        <!-- Row 1 -->
        <div class="memory-item">
          <img src="images\mmm.jpg" alt="Tour guests enjoying their trip">
        </div>
        <div class="memory-item">
          <img src="images\tr.webp" alt="Tourists with guide">
        </div>
        <div class="memory-item">
          <img src="images\fill.avif" alt="Scenic view with tourists">
        </div>
        <div class="memory-item">
          <img src="images\dasd.jpg" alt="Tourists with coconut">
        </div>
        
        <!-- Row 2 -->
        <div class="memory-item">
          <img src="images\med.jpg" alt="Beach memories">
        </div>
        <div class="memory-item">
          <img src="images\iooo.jpg" alt="Group hiking tour">
        </div>
        <div class="memory-item">
          <img src="images\360.jpg" alt="Tourists with souvenirs">
        </div>
        <div class="memory-item">
          <img src="images\unnamed.jpg" alt="Couple with tour guide">
        </div>
      </div>
      
      <!-- Statistics -->
      <div class="tour-stats">
        <div class="stat-item">
          <h3><span class="stat-counter" data-count="5000">0</span><span>+</span></h3>
          <p>Photos Taken</p>
        </div>
        <div class="stat-item">
          <h3><span class="stat-counter" data-count="1000">0</span><span>+</span></h3>
          <p>Happy Travelers</p>
        </div>
        <div class="stat-item">
          <h3><span class="stat-counter" data-count="50">0</span><span>+</span></h3>
          <p>Countries</p>
        </div>
        <div class="stat-item">
          <h3><span class="stat-counter" data-count="500">0</span><span>+</span></h3>
          <p>Tour Memories</p>
        </div>
      </div>
    </div>
  </section>

  <section class="testimonial-section">
    <h2 class="section-title">What Our Travelers Say</h2>
    <p class="section-subtitle">Read authentic reviews from our satisfied travelers around the world</p>
    
    <div class="testimonial-grid">
        <!-- Testimonial 1 -->
        <div class="testimonial-card">
            <div class="quote-mark">"</div>
            <div class="rating">★★★★★</div>
            <p class="review-text">"Our guide's passionate performance unforgettable. The attention to detail and local knowledge was impressive. Best tour I've ever taken!"</p>
            <div class="reviewer">
                <img src="images\dp1.jpg" alt="Sarah Johnson" class="reviewer-img">
                <div class="reviewer-info">
                    <span class="reviewer-name">Sarah Johnson</span>
                    <span class="reviewer-location">United States</span>
                </div>
            </div>
            <div class="tour-details">
                <span>Cultural Heritage Tour</span>
                <span>March 2024</span>
            </div>
        </div>
        
        <!-- Testimonial 2 -->
        <div class="testimonial-card">
            <div class="quote-mark">"</div>
            <div class="rating">★★★★★</div>
            <p class="review-text">"Exceptional from start to finish. They customized everything according to our preferences. Will definitely book again!"</p>
            <div class="reviewer">
                <img src="images\dp3.jpg" alt="David Chen" class="reviewer-img">
                <div class="reviewer-info">
                    <span class="reviewer-name">David Chen</span>
                    <span class="reviewer-location">Singapore</span>
                </div>
            </div>
            <div class="tour-details">
                <span>Island Adventure</span>
                <span>February 2024</span>
            </div>
        </div>
        
        <!-- Testimonial 3 -->
        <div class="testimonial-card">
            <div class="quote-mark">"</div>
            <div class="rating">★★★★★</div>
            <p class="review-text">"The local insights and hidden gems we discovered were amazing. Our guide was knowledgeable and friendly. Highly recommended."</p>
            <div class="reviewer">
                <img src="images\dp4.avif" alt="Emma Wilson" class="reviewer-img">
                <div class="reviewer-info">
                    <span class="reviewer-name">Emma Wilson</span>
                    <span class="reviewer-location">Australia</span>
                </div>
            </div>
            <div class="tour-details">
                <span>City Explorer</span>
                <span>January 2024</span>
            </div>
        </div>
        
        <!-- Testimonial 4 -->
        <div class="testimonial-card">
            <div class="quote-mark">"</div>
            <div class="rating">★★★★★</div>
            <p class="review-text">"An incredible journey with amazing people. The tour was well-organized and our guide made sure everyone was comfortable and engaged."</p>
            <div class="reviewer">
                <img src="images\dp6.jpeg" alt="Michael Brown" class="reviewer-img">
                <div class="reviewer-info">
                    <span class="reviewer-name">Michael Brown</span>
                    <span class="reviewer-location">Canada</span>
                </div>
            </div>
            <div class="tour-details">
                <span>Mountain Trek</span>
                <span>March 2024</span>
            </div>
        </div>
        
        <!-- Testimonial 5 -->
        <div class="testimonial-card">
            <div class="quote-mark">"</div>
            <div class="rating">★★★★★</div>
            <p class="review-text">"Perfectly balanced tour with great activities and free time. The guide's knowledge of local culture and history was impressive!"</p>
            <div class="reviewer">
                <img src="images\sp2.jpg" alt="Sophie Martin" class="reviewer-img">
                <div class="reviewer-info">
                    <span class="reviewer-name">Sophie Martin</span>
                    <span class="reviewer-location">France</span>
                </div>
            </div>
            <div class="tour-details">
                <span>City Tour</span>
                <span>February 2024</span>
            </div>
        </div>
        
        <!-- Testimonial 6 -->
        <div class="testimonial-card">
            <div class="quote-mark">"</div>
            <div class="rating">★★★★★</div>
            <p class="review-text">"Exceeded all expectations! The experiences were authentic and the small group size made it personal and engaging."</p>
            <div class="reviewer">
                <img src="images\dp1.jpg" alt="James Wilson" class="reviewer-img">
                <div class="reviewer-info">
                    <span class="reviewer-name">James Wilson</span>
                    <span class="reviewer-location">UK</span>
                </div>
            </div>
            <div class="tour-details">
                <span>Cultural Tour</span>
                <span>March 2024</span>
            </div>
        </div>
    </div>
    
    <!-- Stats Section -->
 
    
    <a href="#" class="view-all-btn">View All Reviews</a>
</section>

<!-- Tour Guide Registration Section -->
<section class="become-guide-section">
    <div class="container">
      <div class="guide-content">
        <div class="guide-text">
          <h2>Join Our Team of Expert Tour Guides</h2>
          <p>Share your knowledge, passion, and love for Sri Lanka with travelers from around the world.</p>
          
          <ul class="guide-benefits">
            <li>
              <i class="uil uil-check-circle"></i>
              <span>Flexible working schedule</span>
            </li>
            <li>
              <i class="uil uil-check-circle"></i>
              <span>Competitive compensation</span>
            </li>
            <li>
              <i class="uil uil-check-circle"></i>
              <span>Meet people from across the globe</span>
            </li>
            <li>
              <i class="uil uil-check-circle"></i>
              <span>Professional development opportunities</span>
            </li>
          </ul>
          
          <a href="#" class="guide-btn" id="openGuideFormBtn">
            <i class="uil uil-user-plus"></i> Apply to Become a Guide
          </a>
        </div>
        
        <div class="guide-image">
          <img src="images\tour-guide-13559227-10947417-ezgif.com-video-to-gif-converter.gif" alt="Tour Guide">
          <div class="guide-quote">
            <p>"Becoming a tour guide with ClearTours was the best career decision I ever made."</p>
            <span>- Sanjay M., Guide since 2021</span>
          </div>
        </div>
      </div>
    </div>
  </section>
  
  <!-- Tour Guide Application Modal -->
  <div class="guide-modal" id="guideModal">
    <div class="guide-modal-content">
      <span class="close-modal">&times;</span>
      <h2>Tour Guide Application</h2>
      
    <form action="submitGuideApplication" method="post" enctype="multipart/form-data">
  <div class="form-group">
    <label for="guide-name">Full Name</label>
    <input type="text" id="guide-name" name="guide-name" required>
  </div>
  
  <div class="form-group">
    <label for="guide-email">Email</label>
    <input type="email" id="guide-email" name="guide-email" required>
  </div>
  
  <div class="form-group">
    <label for="guide-phone">Phone Number</label>
    <input type="tel" id="guide-phone" name="guide-phone" required>
  </div>
  
  <div class="form-group">
    <label for="language-skills">Languages Spoken</label>
    <input type="text" id="language-skills" name="language-skills" placeholder="e.g., English, Sinhala, Tamil">
  </div>
  
  <div class="form-group">
    <label for="guide-experience">Experience Level</label>
    <select id="guide-experience" name="guide-experience" required>
      <option value="">Select Experience</option>
      <option value="Beginner">Beginner (0-2 years)</option>
      <option value="Intermediate">Intermediate (3-5 years)</option>
      <option value="Experienced">Experienced (5+ years)</option>
    </select>
  </div>
  
  <div class="form-group">
    <label>Specialties</label>
    <div class="checkbox-group">
      <input type="checkbox" id="wildlife" name="guide-specialties" value="Wildlife">
      <label for="wildlife">Wildlife</label>
      
      <input type="checkbox" id="cultural" name="guide-specialties" value="Cultural">
      <label for="cultural">Cultural</label>
      
      <input type="checkbox" id="adventure" name="guide-specialties" value="Adventure">
      <label for="adventure">Adventure</label>
      
      <input type="checkbox" id="beach" name="guide-specialties" value="Beach">
      <label for="beach">Beach</label>
    </div>
  </div>
  
  <div class="form-group">
    <label for="guide-about">About Yourself</label>
    <textarea id="guide-about" name="guide-about" rows="4"></textarea>
  </div>
  
  <div class="form-group">
    <label for="guide-resume">Resume/CV (PDF)</label>
    <input type="file" id="guide-resume" name="guide-resume" accept=".pdf,.doc,.docx">
  </div>
  
  <div class="form-actions">
    <button type="submit" class="submit-btn">Submit Application</button>
  </div>
</form>
    </div>
  </div>
  
  <!-- Add this JavaScript to your script.js file -->
  <script>
  // Tour Guide Modal Functionality
  document.addEventListener('DOMContentLoaded', function() {
    const modal = document.getElementById('guideModal');
    const btn = document.getElementById('openGuideFormBtn');
    const span = document.getElementsByClassName('close-modal')[0];
    
    // Open modal when button is clicked
    btn.onclick = function() {
      modal.style.display = 'flex';
      document.body.style.overflow = 'hidden'; // Prevent scrolling when modal is open
    }
    
    // Close modal when X is clicked
    span.onclick = function() {
      modal.style.display = 'none';
      document.body.style.overflow = 'auto'; // Restore scrolling
    }
    
    // Close modal when clicking outside of it
    window.onclick = function(event) {
      if (event.target == modal) {
        modal.style.display = 'none';
        document.body.style.overflow = 'auto'; // Restore scrolling
      }
    }
    
    // Handle form submission
    document.getElementById('guideApplicationForm').addEventListener('submit', function(event) {
      event.preventDefault();
      // Here you would add code to process the form data
      alert('Thank you for your application! We will review your information and contact you soon.');
      modal.style.display = 'none';
      document.body.style.overflow = 'auto'; // Restore scrolling
    });
  });
  
  </script>



<section class="why-choose-us">
    <div class="container">
      <h2 class="section-title">Why Choose Our Services?</h2>
      <p class="section-subtitle">We're dedicated to providing exceptional travel experiences with attention to every detail</p>
      
      <div class="features-grid">
        <!-- Feature 1 -->
        <div class="feature-card">
          <div class="feature-icon">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <rect width="18" height="11" x="3" y="11" rx="2" ry="2"></rect>
              <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
            </svg>
          </div>
          <h3 class="feature-title">Licensed & Certified</h3>
          <p class="feature-description">Fully licensed tour operator with comprehensive insurance coverage for your peace of mind.</p>
        </div>
        
        <!-- Feature 2 -->
        <div class="feature-card">
          <div class="feature-icon">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <circle cx="12" cy="12" r="10"></circle>
              <path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"></path>
              <path d="M12 17h.01"></path>
            </svg>
          </div>
          <h3 class="feature-title">Best Price Guarantee</h3>
          <p class="feature-description">We offer competitive prices and value for money without compromising on the quality of service.</p>
        </div>
        
        <!-- Feature 3 -->
        <div class="feature-card">
          <div class="feature-icon">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <circle cx="12" cy="12" r="10"></circle>
              <polyline points="12 6 12 12 16 14"></polyline>
            </svg>
          </div>
          <h3 class="feature-title">Flexible Scheduling</h3>
          <p class="feature-description">Choose from various time slots and customize your tour schedule according to your preferences.</p>
        </div>
        
        <!-- Feature 4 -->
        <div class="feature-card">
          <div class="feature-icon">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"></path>
            </svg>
          </div>
          <h3 class="feature-title">Personalized Service</h3>
          <p class="feature-description">Tailored experiences that cater to your specific interests and requirements.</p>
        </div>
        
        <!-- Feature 5 -->
        <div class="feature-card">
          <div class="feature-icon">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M14 9a2 2 0 0 1-2 2H6l-4 4V4c0-1.1.9-2 2-2h8a2 2 0 0 1 2 2v5Z"></path>
              <path d="M18 9h2a2 2 0 0 1 2 2v11l-4-4h-6a2 2 0 0 1-2-2v-1"></path>
            </svg>
          </div>
          <h3 class="feature-title">Expert Local Guides</h3>
          <p class="feature-description">Professional guides with deep local knowledge and years of experience.</p>
        </div>
        
        <!-- Feature 6 -->
        <div class="feature-card">
          <div class="feature-icon">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
              <polyline points="22 4 12 14.01 9 11.01"></polyline>
            </svg>
          </div>
          <h3 class="feature-title">100% Satisfaction</h3>
          <p class="feature-description">Committed to ensuring you have an amazing experience with memories to cherish.</p>
        </div>
      </div>
      
      <!-- Stats Section -->
      <div class="stats-container">
        <div class="stat-item">
          <h3 class="stat-number">10+</h3>
          <p class="stat-label">Years Experience</p>
        </div>
        
        <div class="stat-item">
          <h3 class="stat-number">1000+</h3>
          <p class="stat-label">Happy Clients</p>
        </div>
        
        <div class="stat-item">
          <h3 class="stat-number">150+</h3>
          <p class="stat-label">Tour Destinations</p>
        </div>
        
        <div class="stat-item">
          <h3 class="stat-number">4.9/5</h3>
          <p class="stat-label">Client Rating</p>
        </div>
      </div>
    </div>
  </section>

  <!-- FAQ Section HTML -->
<section class="faq-section">
    <div class="faq-container">
      <div class="faq-header">
        <h2>Frequently Asked Questions</h2>
      </div>
      
      <div class="faq-item">
        <div class="faq-question">
          <h3>How do I book a tour?</h3>
          <span class="faq-toggle">+</span>
        </div>
        <div class="faq-answer">
          <p>Booking a tour is easy! Simply browse our available tours, select your preferred date, and click the 'Book Now' button. Follow the booking process, make your payment, and you'll receive a confirmation email with all the details.</p>
        </div>
      </div>
      
      <div class="faq-item">
        <div class="faq-question">
          <h3>What's included in the tour price?</h3>
          <span class="faq-toggle">+</span>
        </div>
        <div class="faq-answer">
          <p>Our tour prices typically include transportation, professional guide services, entrance fees to attractions mentioned in the itinerary, and selected meals as specified. Accommodation is included for multi-day tours. Personal expenses, optional activities, and travel insurance are not included.</p>
        </div>
      </div>
      
      <div class="faq-item">
        <div class="faq-question">
          <h3>Can I customize my tour?</h3>
          <span class="faq-toggle">+</span>
        </div>
        <div class="faq-answer">
          <p>Yes! We offer customization options for most of our tours. Please contact our team with your specific requirements, and we'll work with you to create a personalized itinerary that meets your preferences and needs.</p>
        </div>
      </div>
      
      <div class="faq-item">
        <div class="faq-question">
          <h3>What's your cancellation policy?</h3>
          <span class="faq-toggle">+</span>
        </div>
        <div class="faq-answer">
          <p>For cancellations made 30+ days before the tour date, a full refund minus a 5% processing fee will be provided. Cancellations 15-29 days before receive a 70% refund. Cancellations 7-14 days before receive a 50% refund. No refunds are available for cancellations less than 7 days before the tour date.</p>
        </div>
      </div>
      
      <div class="faq-item">
        <div class="faq-question">
          <h3>Do you offer group discounts?</h3>
          <span class="faq-toggle">+</span>
        </div>
        <div class="faq-answer">
          <p>Yes, we offer discounts for groups of 6 or more people. The discount percentage varies depending on the tour and group size. Please contact our team for specific information about group rates for your chosen tour.</p>
        </div>
      </div>
      
      <div class="faq-item">
        <div class="faq-question">
          <h3>Are your tours suitable for children?</h3>
          <span class="faq-toggle">+</span>
        </div>
        <div class="faq-answer">
          <p>Many of our tours are family-friendly and suitable for children. Each tour listing indicates age recommendations. Some adventure tours may have age or physical requirements for safety reasons. Please check the specific tour details or contact us if you're planning to travel with children.</p>
        </div>
      </div>
    </div>
    
    <div class="contact-container">
      <div class="contact-header">
        <h2>Still Have Questions?</h2>
        <p>Can't find the answer you're looking for? We're here to help! Reach out to us through any of these channels:</p>
      </div>
      
      <div class="contact-options">
        <div class="contact-option">
          <div class="contact-icon">
            <i class="uil uil-phone"></i>
          </div>
          <h3>Call Us</h3>
          <p>+94 76 257 8974</p>
        </div>
        
        <div class="contact-option">
          <div class="contact-icon">
            <i class="uil uil-envelope"></i>
          </div>
          <h3>Email Us</h3>
          <p>Dipna@gmail.com</p>
        </div>
        
        
      
      <div class="contact-form">
        <h3>Send us a message</h3>
        <form>
          <div class="form-row">
            <div class="form-group">
              <label for="name">Your Name</label>
              <input type="text" id="name" name="name" required>
            </div>
            <div class="form-group">
              <label for="email">Email Address</label>
              <input type="email" id="email" name="email" required>
            </div>
          </div>
          
          <div class="form-row">
            <div class="form-group">
              <label for="phone">Phone Number</label>
              <input type="tel" id="phone" name="phone">
            </div>
            <div class="form-group">
              <label for="subject">Subject</label>
              <select id="subject" name="subject">
                <option value="">Select a subject</option>
                <option value="booking">Booking Inquiry</option>
                <option value="tour">Tour Information</option>
                <option value="cancellation">Cancellation</option>
                <option value="other">Other</option>
              </select>
            </div>
          </div>
          
          <div class="form-row">
            <div class="form-group">
              <label for="travel-date">Travel Date (Optional)</label>
              <input type="date" id="travel-date" name="travel-date">
            </div>
            <div class="form-group">
              <label for="group-size">Group Size (Optional)</label>
              <select id="group-size" name="group-size">
                <option value="">Select group size</option>
                <option value="1-2">1-2 people</option>
                <option value="3-5">3-5 people</option>
                <option value="6-10">6-10 people</option>
                <option value="10+">More than 10 people</option>
              </select>
            </div>
          </div>
          
          <div class="form-group">
            <label for="message">Your Message</label>
            <textarea id="message" name="message" rows="5" required></textarea>
          </div>
          
          <button type="submit" class="submit-btn">Send Message</button>
        </form>
      </div>
    </div>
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