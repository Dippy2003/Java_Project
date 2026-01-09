<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
// Prevent caching of the page
response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setHeader("Expires", "0");
    // The session object is already available due to the session="true" directive in JSP
    HttpSession sn = request.getSession(false); // Get the existing session (do not create a new one)

    if (session == null || session.getAttribute("role") == null || !session.getAttribute("role").equals("Guide")) {
        // Redirect to login page if no session or user is not an admin
        response.sendRedirect("LoginNewjsp.jsp");
        return; // Stop further processing
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Forms</title>

    <!-- Internal CSS for Sky Blue Table Theme -->
    <style>
        table.custom-table {
            width: 80%;
            margin: 0 auto;
            border-collapse: collapse;
            font-family: Arial, sans-serif;
        }

        .custom-table th,
        .custom-table td {
            border: 1px solid #aad4f5;
            padding: 10px;
            text-align: center;
        }

        .custom-table thead {
            background-color: #b5dbf4;
            color: #000;
        }

        .custom-table tbody tr {
            background-color: #e8f4fd;
            transition: background-color 0.3s ease;
        }

        .custom-table tbody tr:hover {
            background-color: #d0eaff;
        }

        .table-container {
            display: flex;
            justify-content: center;
            margin-top: 40px;
        }

        .custom-table .btn {
            padding: 5px 10px;
            font-size: 0.9rem;
            border: none;
            cursor: pointer;
            border-radius: 5px;
            transition: background-color 0.2s ease;
        }

        .custom-table .btn-success {
            background-color: #28a745;
            color: white;
        }

        .custom-table .btn-danger {
            background-color: #dc3545;
            color: white;
        }

        .custom-table .btn-success:hover {
            background-color: #218838;
        }

        .custom-table .btn-danger:hover {
            background-color: #c82333;
        }

        
    .delete-button {
        background-color: red;
        color: white;
        border: none;
        padding: 6px 11px;
        font-size: 15px;
        cursor: pointer;
        border-radius: 4px;
    }

    .delete-button:hover {
        background-color: darkred;
    }
</style>
        
 

    <link rel="stylesheet" href="https://unicons.iconscout.com/release/v4.0.0/css/line.css">
    <link rel="stylesheet" href="style.css">
    <script src="script.js" defer></script>

    <meta charset='utf-8'>
    <meta http-equiv='X-UA-Compatible' content='IE=edge'>
    <title>footer</title>
    <meta name='viewport' content='width=device-width, initial-scale=1'>
    <link rel='stylesheet' type='text/css' media='screen' href='css/footer.css'>
    <script src='main.js'></script>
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
            <li><a href="bookingGuid.jsp">Tours</a></li>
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






<!-- Main Table Content -->
<main class="table-container">
    <div>
        <h1 style="text-align:left; margin-bottom: 20px;">Guide Dashboard</h1>
        <table class="custom-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Package Name</th>
                    <th>E mail</th>
                    <th>SLTDA Reg No.</th>
                    <th>Tour Route</th>
                    <th>Tour Description</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="cat" items="${allData}">
                    <tr>
                        <td>${cat.id}</td>
                        <td>${cat.address}</td>
                        <td>${cat.email}</td>
                        <td>${cat.sltda}</td>
                        <td>${cat.route}</td>
                        <td>${cat.description}</td>
                        <td>
                            <div style="display:flex; gap:5px; justify-content:center;">
                            
                                <a href="update1.jsp?id=${cat.id}&name=${cat.name}&c_number=${cat.c_number}&sltda=${cat.sltda}&route=${cat.route}&address=${cat.address}&description=${cat.description}&gender=${cat.gender}&email=${cat.email}"
                                   class="btn btn-success btn-sm">Update
                                </a>

                                <form action="DeleteServlet" method="post">
                                     <input type="hidden" name="id" value="${cat.id}" />
                                     <button type="submit" class="delete-button">Delete</button>
                                </form>
    
                              
                               
                            </div>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</main>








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
