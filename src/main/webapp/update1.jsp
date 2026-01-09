<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tour guide Application Form</title>
<meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tour Guide - ClearTours</title>
    <link rel="stylesheet" href="https://unicons.iconscout.com/release/v4.0.0/css/line.css">
    <link rel="stylesheet" href="css/style.css">
    <script src="script/script.js" defer></script>
    
    
    
    <meta charset='utf-8'>
    <meta http-equiv='X-UA-Compatible' content='IE=edge'>
    <title>footer</title>
    <meta name='viewport' content='width=device-width, initial-scale=1'>
    <link rel='stylesheet' type='text/css' media='screen' href='css/footer.css'>
    <script src='main.js'></script>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        /* Space below navbar */
        .container {
            max-width: 600px;
            background: white;
            padding: 20px;
            margin: 120px auto 50px; /* Adjusted margin to fit below navbar */
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #007BFF;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }

        input, textarea {
            width: 95%;
            padding: 10px;
            border: 2px solid #ccc;
            border-radius: 5px;
            transition: 0.3s;
            font-size: 16px;
        }

        input:focus, textarea:focus {
            border-color: #007BFF;
            box-shadow: 0 0 8px rgba(0, 123, 255, 0.5);
            outline: none;
        }

        .submit-btn {
            width: 100%;
            background-color: #007BFF;
            color: white;
            border: none;
            padding: 12px;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
        }

        .submit-btn:hover {
            background-color: #0056b3;
        }
        
    </style>
</head>
<body>

<nav class="nav">
      <div class="nav-center">
        <i class="uil uil-bars navOpenBtn"></i>
        <a href="#" class="logo">ClearTours</a>
        <ul class="nav-links">
          <i class="uil uil-times navCloseBtn"></i>
          <li><a href="#">Home</a></li>
          <li><a href="#">Destinations</a></li>
          <li><a href="#">Tours</a></li>
          
          <li><a href="#">About Us</a></li>
          <li><a href="#">Contact</a></li>
          <!-- Auth buttons for mobile view -->
          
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
          <a href="#" class="auth-btn signin-btn">
            <i class="uil uil-user"></i>
            Sign In
          </a>
          <a href="#" class="auth-btn signup-btn">
            <i class="uil uil-user-plus"></i>
            Sign Up
          </a>
        </div>
      </div>
    </nav>
    
    <div class="content">
      <h1>Welcome to ClearTours</h1>
      <p></p>
    </div>


<%
String id = request.getParameter("id");
String name = request.getParameter("name");
String address = request.getParameter("address");
String c_number = request.getParameter("c_number");
String gender = request.getParameter("gender");
String email = request.getParameter("email");
String sltda = request.getParameter("sltda");
String route = request.getParameter("route");
String description = request.getParameter("description");

%>

<div class="content">
    <!-- Tour Guide Form -->
    <div class="container">
     
        <h2>Tour Information</h2>
        <form action="updatedata1Servlet" method="post">
        
         
        
                   <div class="form-group">
                <label for="name">Name :</label>
                <input type="text"  name="name" value="<%=name%>" >
            </div>
        
            <div class="form-group">
                <label for="name">Package Name :</label>
                <input type="text"  name="address" value="<%=address%>" >
            </div>
            
           <div class="form-group">
                <label for="name"> Application ID:</label>
                <input type="text"  name="id" value="<%=id%>" readonly>
            </div>

            <div class="form-group">
                <label for="name">Contact Number:</label>
                <input type="text"  name="c_number" value="<%=c_number%>" >
            </div>

              
              <div class="form-group">
                <label for="name">Gender :</label>
                <input type="text"  name="gender"  value="<%=gender%>" >
            </div>

             <div class="form-group">
                <label for="name">Email :</label>
                <input type="text"  name="email"  value="<%=email%>" >
            </div>

           <div class="form-group">
                <label for="sltda">SLTDA Registration Number:</label>
                <input type="text"  name="sltda"value="<%=sltda%>" placeholder="Enter SLTDA number" >
            </div>
            <div class="form-group">
                <label for="route">Tour Route:</label>
                <input type="text"  name="route" value="<%=route%>" placeholder="Enter the tour route in order, separated by commas" >
            </div>
           
            
            
            <div class="form-group">
            <label for="description">Description:</label>
            <textarea name="description" rows="4" cols="50"><%= description %></textarea>
            </div>

            
            <button type="submit" class="submit-btn">Update Data</button>
            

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
    
    
</body>
 
</html>