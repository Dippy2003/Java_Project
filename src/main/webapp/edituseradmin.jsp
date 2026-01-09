<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.customer.Customer" %>
<%@ page session="true" %> <!-- Ensure session is active -->

<%

response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); 
response.setHeader("Expires", "0");

// The session object is already available due to the session="true" directive in JSP
HttpSession sn = request.getSession(false); 

if (sn == null || sn.getAttribute("role") == null || !sn.getAttribute("role").equals("Admin")) {
    // Redirect to login page if no session or user is not an admin
    response.sendRedirect("LoginNewjsp.jsp");
    return; // Stop further processing
}

// Get the customer object from the request attributes
Customer customer = (Customer) request.getAttribute("customer");
if (customer == null) {
    // If no customer object found, redirect back to admin dashboard
    response.sendRedirect("Admin_Dashboard.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit User - ClearTours Admin</title>
    <link rel="stylesheet" href="https://unicons.iconscout.com/release/v4.0.0/css/line.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="style.css" />
    <link rel="stylesheet" href="footer.css" />
    <link rel="stylesheet" href="css/Admin.css" />
     <link rel="stylesheet" href="css/editfromadmin.css" />
    <style>
      
    </style>
</head>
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
    
    <!-- Navigation -->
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
                <i class="uil uil-bars navOpenBtn"></i>
            </ul>
        </div>
        <div class="nav-right">
            <div class="auth-buttons">
                <a href="adminDashboard.jsp" class="auth-btn">
                    <i class="uil uil-estate"></i>
                    Dashboard
                </a>
                <a href="logout" class="auth-btn signup-btn">
                    <i class="uil uil-signout"></i>
                    Log Out
                </a>
            </div>
        </div>
    </nav>
    
    <!-- Sidebar -->
    <div id="sidebar" class="sidebar">
        <button id="closeSidebarBtn" class="close-sidebar-btn">&times;</button>
        <ul class="sidebar-links">
            <li><a href="ClearTour_Home.jsp">Home</a></li>
            <li><a href="booking.jsp">Tours</a></li>
            <li><a href="Aboutus.jsp">About Us</a></li>
            <li><a href="ContactUs.jsp">Contact</a></li>
            <li><a href="adminDashboard.jsp">Admin Dashboard</a></li>
        </ul>
    </div>
    
    <!-- Page Content -->
    <div class="page-content">
        <!-- Edit User Form -->
        <div class="edit-user-container">
            <div class="edit-user-header">
                <h2 class="edit-user-title">Edit User Profile</h2>
                <p class="edit-user-subtitle">Update user information and credentials</p>
            </div>
            
            <div id="successMessage" class="success-message">
                Changes have been saved successfully!
            </div>
            
            <form class="edit-form" action="UpdateCustomerServlet" method="post">
                <div class="edit-form-container">
                    <!-- Left Column - User Information -->
                    <div class="user-info-section">
                        <h3 class="section-title">User Information</h3>
                        
                        <!-- Hidden Input for User ID -->
                        <input type="hidden" name="userId" value="<%= customer.getId() %>">
                        
                        <!-- User ID (Read-only) -->
                        <div class="form-group readonly-field">
                            <label>User ID:</label>
                            <div class="input-with-icon">
                                <i class="uil uil-info-circle input-icon"></i>
                                <input type="text" value="<%= customer.getId() %>" readonly disabled>
                            </div>
                        </div>
                        
                        <!-- Name Field -->
                        <div class="form-group">
                            <label for="name">Full Name:</label>
                            <div class="input-with-icon">
                                <i class="uil uil-user input-icon"></i>
                                <input type="text" id="name" name="name" value="<%= customer.getName() %>" required>
                            </div>
                        </div>
                        
                        <!-- Email Field -->
                        <div class="form-group">
                            <label for="email">Email Address:</label>
                            <div class="input-with-icon">
                                <i class="uil uil-envelope input-icon"></i>
                                <input type="email" id="email" name="email" value="<%= customer.getEmail() %>" required>
                            </div>
                        </div>
                        
                        <!-- Phone Field -->
                        <div class="form-group">
                            <label for="phone">Phone Number:</label>
                            <div class="input-with-icon">
                                <i class="uil uil-phone input-icon"></i>
                                <input type="text" id="phone" name="phone" value="<%= customer.getPhone() %>" required>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Right Column - Login Credentials -->
                    <div class="user-credentials-section">
                        <h3 class="section-title">Login Credentials</h3>
                        
                        <!-- Username Field -->
                        <div class="form-group">
                            <label for="username">Username:</label>
                            <div class="input-with-icon">
                                <i class="uil uil-user-circle input-icon"></i>
                                <input type="text" id="username" name="username" value="<%= customer.getUserName() %>" required>
                            </div>
                        </div>
                        
                        <!-- Password Field -->
                        <div class="form-group">
                            <label for="password">Password:</label>
                            <div class="input-with-icon">
                                <i class="uil uil-lock input-icon"></i>
                                <input type="password" id="password" name="password" placeholder="Leave blank to keep current password">
                            </div>
                            <p class="password-note">Leave blank to keep the current password unchanged.</p>
                        </div>
                        
                        <!-- Confirm Password Field -->
                        <div class="form-group">
                            <label for="confirmPassword">Confirm Password:</label>
                            <div class="input-with-icon">
                                <i class="uil uil-lock-access input-icon"></i>
                                <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm new password">
                            </div>
                        </div>
                        
                        <!-- Form Actions -->
                        <div class="form-actions">
                            <button type="button" class="cancel-btn" onclick="window.location.href='Admin_Dashboard.jsp'">
                                <i class="uil uil-times"></i> Cancel
                            </button>
                            <button type="submit" class="save-btn" id="saveButton">
                                <i class="uil uil-save"></i> Save Changes
                            </button>
                        </div>
                    </div>
                </div>
            </form>
        </div>
    </div>
    
    <!-- Footer -->
    <footer class="footer">
        <div class="copyright-bar">
            <div class="copyright-container">
                <p>© 2025 Clear Tours. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        // Handle sidebar toggle on mobile
        document.addEventListener('DOMContentLoaded', function() {
            const navOpenBtn = document.querySelector('.navOpenBtn');
            const navCloseBtn = document.querySelector('.navCloseBtn');
            const sidebar = document.getElementById('sidebar');
            const closeSidebarBtn = document.getElementById('closeSidebarBtn');
            
            navOpenBtn.addEventListener('click', function() {
                sidebar.classList.add('active');
            });
            
            navCloseBtn.addEventListener('click', function() {
                sidebar.classList.remove('active');
            });
            
            closeSidebarBtn.addEventListener('click', function() {
                sidebar.classList.remove('active');
            });
            
            // Password validation
            const passwordInput = document.getElementById('password');
            const confirmPasswordInput = document.getElementById('confirmPassword');
            const saveButton = document.getElementById('saveButton');
            const form = document.querySelector('.edit-form');
            
            form.addEventListener('submit', function(e) {
                if (passwordInput.value !== '' && passwordInput.value !== confirmPasswordInput.value) {
                    e.preventDefault();
                    alert('Password and Confirm Password do not match!');
                    confirmPasswordInput.focus();
                }
            });
            
            // Simulate success message
            saveButton.addEventListener('click', function() {
                // This is just for demonstration - the actual form submit will handle navigation
                if (passwordInput.value === '' || passwordInput.value === confirmPasswordInput.value) {
                    const successMessage = document.getElementById('successMessage');
                    successMessage.style.display = 'block';
                    
                    // Hide after 3 seconds (only for preview purposes)
                    setTimeout(() => {
                        successMessage.style.display = 'none';
                    }, 3000);
                }
            });
        });
    </script>
</body>
</html>