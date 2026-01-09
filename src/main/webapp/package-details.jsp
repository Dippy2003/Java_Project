<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.booking.PackageDBUtil, com.booking.Package" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Package Details</title>
     <link rel="stylesheet" href="footer.css" />
      <link rel="stylesheet" href="style.css" />
       <link rel="stylesheet" href="css/PackageDetails.css" />
      <script src="HomeScript.js" defer></script>
       <script src="script.js" defer></script>
       
    <link rel="stylesheet" href="https://unicons.iconscout.com/release/v4.0.0/css/line.css">
    <style>
    

    </style>
</head>
<body>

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
          <a href="logout" class="auth-btn signup-btn">
          <i class="uil uil-user-plus"></i>
          Log Out
        </a>
           
          </div>
        </div>
      </nav>
    
    <%
        // Get package ID from request parameter
        String packageIdParam = request.getParameter("id");
        int packageId = 0;
        Package pkg = null;

        try {
            packageId = Integer.parseInt(packageIdParam);
            pkg = PackageDBUtil.getPackageById(packageId);
        } catch (NumberFormatException | NullPointerException e) {
            response.sendRedirect("ClearTour_Home.jsp");
            return;
        }

        if (pkg == null) {
            response.sendRedirect("ClearTour_Home.jsp");
            return;
        }
    %>

    <div class="package-details-container">
        <div class="package-image">
            <img src="<%= pkg.getImagePath1() %>" alt="<%= pkg.getPackageName() %>">
        </div>
        <div class="package-info">
            <h1 class="package-title"><%= pkg.getPackageName() %></h1>
            
            <div class="package-details">
                <p><strong><i class="uil uil-map-marker"></i> Destination:</strong> <%= pkg.getDestination() %></p>
                <p><strong><i class="uil uil-calendar-alt"></i> Duration:</strong> <%= pkg.getDurationDays() %> days</p>
                <p><strong><i class="uil uil-tag"></i> Package Type:</strong> <%= pkg.getPackageType() %></p>
                <p><strong><i class="uil uil-users-alt"></i> Number of People:</strong> Up to <%= pkg.getNop() %> persons</p>
                <p><strong><i class="uil uil-bus"></i> Transport Type:</strong> <%= pkg.getTransportType() %></p>
                <p><strong><i class="uil uil-money-bill"></i> Price per Person:</strong> LKR <%= String.format("%.2f", pkg.getPricePerPerson()) %></p>
                <p><strong><i class="uil uil-file-alt"></i> Description:</strong> <%= pkg.getDescription() %></p>
                <p><strong><i class="uil uil-calendar-alt"></i> Available:</strong> From <%= pkg.getAvailableFrom() %> to <%= pkg.getAvailableTo() %></p>
            </div>

            <form action="Booking_now.jsp" method="get">
                <input type="hidden" name="packageID" value="<%= pkg.getPackageID() %>">
                <input type="hidden" name="packageName" value="<%= pkg.getPackageName() %>">
                <input type="hidden" name="destination" value="<%= pkg.getDestination() %>">
                <input type="hidden" name="duration" value="<%= pkg.getDurationDays() %>">
                <input type="hidden" name="packageType" value="<%= pkg.getPackageType() %>">
                <input type="hidden" name="basePrice" value="<%= pkg.getPricePerPerson() %>">
                <button type="submit" class="book-now-btn">Book Now</button>
            </form>
        </div>
    </div>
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