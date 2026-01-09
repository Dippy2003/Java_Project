<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
// Prevent caching of the page
response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setHeader("Expires", "0");
    // The session object is already available due to the session="true" directive in JSP
    HttpSession sn = request.getSession(false); // Get the existing session (do not create a new one)

    if (session == null || session.getAttribute("role") == null || !session.getAttribute("role").equals("CP")) {
        // Redirect to login page if no session or user is not an admin
        response.sendRedirect("LoginNewjsp.jsp");
        return; // Stop further processing
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ClearTours Manager Dashboard</title>
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="CSS/bootstrap.min.css">
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- Google Fonts -->
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap">
    <link rel="stylesheet" href="style.css" />
     <link rel="stylesheet" href="footer.css" />
     <link rel="stylesheet" href="css/TGM.css" />
     <link rel="stylesheet" href="css/TGM.css" />
    <style>
       .info-card {
    background-color: #ffffff;
    border-left: 6px solid #007bff;
    padding: 20px;
    max-width: 600px;
    text-align: left;
    font-size: 16px;
    line-height: 1.6;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
    border-radius: 10px;
}
    </style>
</head>
<body>
   <nav class="nav">
        <div class="nav-center">
          <i class="uil uil-bars navOpenBtn"></i>
          <a href="ClearTour_Home1.jsp" class="logo">ClearTours</a>
          <ul class="nav-links">
            <i class="uil uil-times navCloseBtn"></i>
           
            <li><a href="ClearTour_Home1.jsp">Home</a></li>
            <li><a href="booking.jsp">Tours</a></li>
            <li><a href="Aboutus.jsp">About Us</a></li>
          <li><a href="ContactUs.jsp">Contact</a></li>
          <i class="uil uil-bars navOpenBtn"></i>
          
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
<!-- Sidebar -->

    <!-- Main Content Area -->
    <div class="main-content">
        <div class="page-header">
            <div>
                <h1 class="page-title">Manager Dashboard</h1>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="#">Home</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Dashboard</li>
                    </ol>
                </nav>
            </div>
            
            <div class="date-info">
                <i class="fas fa-calendar-alt"></i> <span id="current-date">May 18, 2025</span>
            </div>
        </div>

        <!-- Dashboard Stats -->
        <div class="dashboard-stats">
            <div class="stat-card">
                <div class="stat-icon blue">
                    <i class="fas fa-suitcase"></i>
                </div>
                <div class="stat-info">
                    <div class="stat-number">124</div>
                    <div class="stat-title">Active Packages</div>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon green">
                    <i class="fas fa-users"></i>
                </div>
                <div class="stat-info">
                    <div class="stat-number">1,253</div>
                    <div class="stat-title">Customers</div>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon orange">
                    <i class="fas fa-calendar-check"></i>
                </div>
                <div class="stat-info">
                    <div class="stat-number">348</div>
                    <div class="stat-title">Bookings This Month</div>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon red">
                    <i class="fas fa-chart-line"></i>
                </div>
                <div class="stat-info">
                    <div class="stat-number">LKR 2.4M</div>
                    <div class="stat-title">Monthly Revenue</div>
                </div>
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="quick-actions">
            <a href="Register.jsp" class="action-card">
                <div class="action-icon">
                    <i class="fas fa-plus"></i>
                </div>
                <div class="action-title">New Package</div>
                <div class="action-desc">Add a new tour package to the catalog</div>
            </a>
            
            <a href="GetAllYServlet?userType=Manager" class="action-card">
                <div class="action-icon">
                    <i class="fas fa-edit"></i>
                </div>
                <div class="action-title">Manage Packages</div>
                <div class="action-desc">Update or delete existing packages</div>
            </a>
            
            <a href="GetAllYServlet?userType=customer" class="action-card">
                <div class="action-icon">
                    <i class="fas fa-user-friends"></i>
                </div>
                <div class="action-title">Customer View</div>
                <div class="action-desc">See what customers are viewing</div>
            </a>
            
            <a href="#" class="action-card">
                <div class="action-icon">
                    <i class="fas fa-file-invoice-dollar"></i>
                </div>
                <div class="action-title">Financial Reports</div>
                <div class="action-desc">View sales and revenue reports</div>
            </a>
        </div>

 

    <!-- JavaScript -->
    <script>
        // Set current date
        const today = new Date();
        const options = { year: 'numeric', month: 'long', day: 'numeric' };
        document.getElementById('current-date').textContent = today.toLocaleDateString('en-US', options);
        
        // Mobile menu toggle
        const menuToggle = document.getElementById('menu-toggle');
        const sidebar = document.getElementById('sidebar');
        
        menuToggle.addEventListener('click', function() {
            sidebar.classList.toggle('active');
        });
        
        // Close sidebar when clicked outside on mobile
        document.addEventListener('click', function(event) {
            const isClickInsideSidebar = sidebar.contains(event.target);
            const isClickInsideToggle = menuToggle.contains(event.target);
            
            if (!isClickInsideSidebar && !isClickInsideToggle && window.innerWidth <= 576) {
                sidebar.classList.remove('active');
            }
        });
    </script>
    <!-- Info Card -->
    <div class="info-card">
        <strong><i class="fas fa-lightbulb"></i> Tip for Tour Package Managers:</strong><br>
        You are the architect of every memorable journey. Use your dashboard to manage destinations, optimize customer satisfaction, and make every trip unforgettable. Great adventures start with great management!
    </div>
    <br>
    <div class="info-card">
        <strong><i class="fas fa-lightbulb"></i> Please check notications:</strong><br>
       As the manager, I take full responsibility for regularly checking and responding to emails in a timely and professional manner. This ensures smooth communication within the team, prompt attention to inquiries from clients or stakeholders, and efficient handling of important updates or issues. I understand the importance of staying informed and maintaining clear channels of communication, and I am committed to managing the email correspondence diligently as part of my managerial duties.
    </div>
</body>
</html>