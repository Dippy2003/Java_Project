<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.staff.StaffDBUtil, com.staff.Staff, java.util.List" %>
<%@ page import="com.staff.CustomerDBUtil, com.staff.Customer" %>
<%@ page session="true" %> 

<%
// Prevent caching of the page
response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setHeader("Expires", "0");
    // The session object is already available due to the session="true" directive in JSP
    HttpSession sn = request.getSession(false); // Get the existing session (do not create a new one)

    if (session == null || session.getAttribute("role") == null || !session.getAttribute("role").equals("Admin")) {
        // Redirect to login page if no session or user is not an admin
        response.sendRedirect("LoginNewjsp.jsp");
        return; // Stop further processing
    }
%>




<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ClearTours Admin Dashboard</title>
    <link rel="stylesheet" href="https://unicons.iconscout.com/release/v4.0.0/css/line.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="style.css" />
     <link rel="stylesheet" href="footer.css" />
     <link rel="stylesheet" href="css/Admin.css" />
    <script src="script.js" defer></script>
     <script src="HomeScript.js" defer></script>
      <script src="script/adminchart.js" defer></script>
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

    <div class="admin-container">
        <div class="dashboard-header">
            <h1 class="dashboard-title">Admin Dashboard</h1>
            <div class="dashboard-actions">
                <button><i class="uil uil-refresh"></i> Refresh Data</button>
            </div>
        </div>

       <div class="dashboard-cards">
    <div class="card">
        <div class="card-title">Total Users</div>
        <div class="card-value" id="total-users">
            <% 
                try {
                    int userCount = CustomerDBUtil.getAllCustomers().size();
                    out.print(userCount);
                    // Store in JavaScript variable for charts
                    %><script>var totalUsers = <%= userCount %>;</script><%
                } catch(Exception e) {
                    out.print("--");
                    %><script>var totalUsers = 0;</script><%
                }
            %>
        </div>
        <div class="card-chart">
            <canvas id="usersChart"></canvas>
        </div>
    </div>
    <div class="card">
        <div class="card-title">Total Staff</div>
        <div class="card-value" id="total-staff">
            <% 
                try {
                    int staffCount = StaffDBUtil.getAllStaff().size();
                    out.print(staffCount);
                    // Store in JavaScript variable for charts
                    %><script>var totalStaff = <%= staffCount %>;</script><%
                } catch(Exception e) {
                    out.print("--");
                    %><script>var totalStaff = 0;</script><%
                }
            %>
        </div>
        <div class="card-chart">
            <canvas id="staffChart"></canvas>
        </div>
    </div>
    <div class="card">
        <div class="card-title">Active Tours</div>
        <div class="card-value">18</div>
        <div class="card-chart">
            <canvas id="toursChart"></canvas>
        </div>
    </div>
    <div class="card">
        <div class="card-title">New Bookings</div>
        <div class="card-value">56</div>
        <div class="card-chart">
            <canvas id="bookingsChart"></canvas>
        </div>
    </div>
</div>


<script>

</script>
<div class="table-header" style="margin-top: 20px;">
    <h2 class="table-title">Guide Requests</h2>
    <button class="add-button" id="viewGuideRequestsBtn" onclick="location.href='viewApplications.jsp'">
        <i class="uil uil-list-ul"></i> View Guide Requests
    </button>
</div>
        <div class="tables-container">
    <!-- First table section (User Management) -->
    <div class="table-section">
        <div class="table-header">
            <h2 class="table-title">User Management</h2>
            <button class="add-button" id="addUserBtn"onclick="location.href='customerinsert.jsp'">
                 Add User
            </button>
        </div>
        <table>
            <thead>
                <tr>
                    <th>User ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% 
                try {
                    List<Customer> customers = CustomerDBUtil.getAllCustomers();
                    for (Customer customer : customers) { 
                %>
                <tr>
                    <td><%= customer.getId() %></td>
                    <td><%= customer.getName() %></td>
                    <td><%= customer.getEmail() %></td>
                    <td><%= customer.getPhone() %></td>
                   <td class="action-buttons"> 

<td class="action-buttons">
    <form action="EditUserServlet" method="get" style="display:inline;">
        <input type="hidden" name="userId" value="<%= customer.getId() %>">
        <button type="submit" class="edit-btn">Edit</button>
    </form>
    <form action="DeleteCustomerServlet" method="post" style="display:inline;">
        <input type="hidden" name="cusid" value="<%= customer.getId() %>">
        <button type="submit" class="delete-btn">Delete</button>
    </form>
</td>
                </tr>
                <% 
                    }
                } catch(Exception e) {
                    out.println("<tr><td colspan='5'>Error loading customer data</td></tr>");
                }
                %>
            </tbody>
        </table>
    </div>

    <!-- Second table section (Staff Management) - now placed inside the same tables-container -->
    <div class="table-section">
        <div class="table-header">
            <h2 class="table-title">Staff Management</h2>
            <button class="add-button" id="addStaffBtn">
                <i class="uil uil-plus"></i> Add Staff
            </button>
        </div>
        <table>
            <thead>
                <tr>
                    <th>Staff ID</th>
                    <th>Name</th>
                    <th>Position</th>
                    <th>Email</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% 
                try {
                    List<Staff> staffList = StaffDBUtil.getAllStaff();
                    for (Staff staff : staffList) { 
                %>
                <tr>
                    <td><%= staff.getStaffId() %></td>
                    <td><%= staff.getName() %></td>
                    <td><%= staff.getPosition() %></td>
                    <td><%= staff.getEmail() %></td>
                    <td class="action-buttons">
                        <!-- Edit Button -->
                        <button 
                            class="edit-btn"
                            onclick="
                                openEditModal(
                                    '<%= staff.getStaffId() %>', 
                                    '<%= staff.getName() %>', 
                                    '<%= staff.getPosition() %>', 
                                    '<%= staff.getEmail() %>', 
                                    '<%= staff.getPhone() %>', 
                                    '<%= staff.getHireDate() %>', 
                                    '<%= staff.getSalary() %>'
                                )"
                        >
                            Edit
                        </button>

                        <!-- Delete Button -->
                        <form action="DeleteStaff" method="post" style="display:inline;">
                            <input type="hidden" name="staffId" value="<%= staff.getStaffId() %>">
                            <button type="submit" class="delete-btn">Delete</button>
                        </form>
                    </td>
                </tr>
                <% 
                    }
                } catch(Exception e) {
                    out.println("<tr><td colspan='5'>Error loading staff data</td></tr>");
                }
                %>
            </tbody>
        </table>
    </div>
</div>

<!-- Edit Staff Modal -->
<div class="modal" id="editStaffModal">
    <div class="modal-content">
        <div class="modal-header">
            <h3>Edit Staff Member</h3>
            <button class="close-btn" onclick="closeEditModal()">×</button>
        </div>

        <!-- Edit Form -->
        <form action="updateStaff" method="post">
            <!-- Hidden Input for Staff ID -->
            <input type="hidden" id="editStaffId" name="staffId">

            <!-- Name Field -->
            <div class="form-group">
                <label>Name:</label>
                <input type="text" id="editName" name="name" required>
            </div>

            <!-- Position Field -->
            <div class="form-group">
                <label>Position:</label>
                <input type="text" id="editPosition" name="position" required>
            </div>

            <!-- Email Field -->
            <div class="form-group">
                <label>Email:</label>
                <input type="email" id="editEmail" name="email" required>
            </div>

            <!-- Phone Field -->
            <div class="form-group">
                <label>Phone:</label>
                <input type="text" id="editPhone" name="phone">
            </div>

            <!-- Hire Date Field -->
            <div class="form-group">
                <label>Hire Date:</label>
                <input type="date" id="editHireDate" name="hireDate">
            </div>

            <!-- Salary Field -->
            <div class="form-group">
                <label>Salary:</label>
                <input type="number" step="0.01" id="editSalary" name="salary">
            </div>

            <!-- Form Actions -->
            <div class="form-actions">
                <button type="submit" class="save-btn">Update</button>
                <button type="button" class="cancel-btn" onclick="closeEditModal()">Cancel</button>
            </div>
        </form>
    </div>
</div>
<div class="modal" id="editUserModal">
    <div class="modal-content">
        <div class="modal-header">
            <h3>Edit User Details</h3>
            <button class="close-btn" onclick="closeEditModal()">×</button>
        </div>
        <form id="editUserForm" action="UpdateCustomerServlet" method="post">
            <!-- Hidden Input for User ID -->
            <input type="hidden" id="editUserId" name="userId">

            <!-- Name Field -->
            <div class="form-group">
                <label>Name:</label>
                <input type="text" id="editUserName" name="name" required>
            </div>

            <!-- Email Field -->
            <div class="form-group">
                <label>Email:</label>
                <input type="email" id="editUserEmail" name="email" required>
            </div>

            <!-- Phone Field -->
            <div class="form-group">
                <label>Phone:</label>
                <input type="text" id="editUserPhone" name="phone">
            </div>

            <!-- Form Actions -->
            <div class="form-actions">
                <button type="submit" class="save-btn">Update</button>
                <button type="button" class="cancel-btn" onclick="closeEditModal()">Cancel</button>
            </div>
        </form>
    </div>
</div>

<script>
// Function to open modal and populate fields
function openEditModal(staffId, name, position, email, phone, hireDate, salary) {
    document.getElementById('editStaffId').value = staffId;
    document.getElementById('editName').value = name;
    document.getElementById('editPosition').value = position;
    document.getElementById('editEmail').value = email;
    document.getElementById('editPhone').value = phone;
    document.getElementById('editHireDate').value = hireDate;
    document.getElementById('editSalary').value = salary;

    // Show Modal
    document.getElementById('editStaffModal').style.display = 'flex';
}

// Function to close modal
function closeEditModal() {
    document.getElementById('editStaffModal').style.display = 'none';
}

</script>



    <!-- Add Staff Modal -->
   <!-- Add Staff Modal -->
<div class="modal" id="staffModal">
    <div class="modal-content">
        <div class="modal-header">
            <h3 class="modal-title">Add New Staff</h3>
            <button class="close-btn">&times;</button>
        </div>
        <form action="addStaff" method="post">
            <div class="form-group">
                <label for="staffName">Name</label>
                <input type="text" id="staffName" name="name" required>
            </div>
            <div class="form-group">
                <label for="staffPosition">Position</label>
                <input type="text" id="staffPosition" name="position" required>
            </div>
            <div class="form-group">
                <label for="staffEmail">Email</label>
                <input type="email" id="staffEmail" name="email" required>
            </div>
            <div class="form-group">
                <label for="staffPhone">Phone</label>
                <input type="text" id="staffPhone" name="phone">
            </div>
            <div class="form-group">
                <label for="staffHireDate">Hire Date</label>
                <input type="date" id="staffHireDate" name="hireDate">
            </div>
            <div class="form-group">
                <label for="staffSalary">Salary</label>
                <input type="number" step="0.01" id="staffSalary" name="salary">
            </div>
            <div class="form-group">
                <label for="staffPassword">Password</label>
                <input type="password" id="staffPassword" name="password" required>
            </div>
            <div class="form-actions">
                <button type="button" class="cancel-btn">Cancel</button>
                <button type="submit" class="save-btn">Save</button>
            </div>
        </form>
    </div>
</div>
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
        // Modal functionality
        document.addEventListener('DOMContentLoaded', function() {
            const userModal = document.getElementById('userModal');
            const staffModal = document.getElementById('staffModal');
            
            document.getElementById('addUserBtn').addEventListener('click', function() {
                userModal.style.display = 'flex';
            });
            
            document.getElementById('addStaffBtn').addEventListener('click', function() {
                staffModal.style.display = 'flex';
            });
            
            // Close modals when clicking the X button
            document.querySelectorAll('.close-btn').forEach(function(btn) {
                btn.addEventListener('click', function() {
                    userModal.style.display = 'none';
                    staffModal.style.display = 'none';
                });
            });
            
            // Close modals when clicking cancel button
            document.querySelectorAll('.cancel-btn').forEach(function(btn) {
                btn.addEventListener('click', function() {
                    userModal.style.display = 'none';
                    staffModal.style.display = 'none';
                });
            });
            
            // Close modals when clicking outside
            window.addEventListener('click', function(event) {
                if (event.target == userModal) {
                    userModal.style.display = 'none';
                }
                if (event.target == staffModal) {
                    staffModal.style.display = 'none';
                }
            });
        });
        
        
    </script>
<!-- Add this before the closing body tag -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.9.1/chart.min.js"></script>
</body>
</html>
