<%
    
    HttpSession sessio = request.getSession(false);

    
    if (session == null || session.getAttribute("user") == null) {
       
    	 response.sendRedirect("LoginNewjsp.jsp"); 
        return; 
    }
%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset='utf-8'>
<title>Edit Profile</title>
<meta name='viewport' content='width=device-width, initial-scale=1'>
<!-- <link rel='stylesheet' type='text/css' media='screen' href='editprofile.css'> -->
<style>
body {
	margin: 0;
}

.container {
	display: grid;
	grid-template-columns: repeat(50, 1fr);
	grid-template-rows: repeat(24, 50px);
	margin-top: 0;
	padding-top: 0;
}

.box1 {
	background-color: #11dfdf;
	grid-column: 1/51;
	grid-row: 1/4;
	padding-top: 10px;
}

.delete {
  display: flex;
  justify-content: flex-end; /* Align button to right, change as needed */
  margin-top: 10px;
  padding: 10px;
}

.delete-btn {
  padding: 12px 24px;
  background-color: #e63946;     /* Soft red */
  color: #fff;
  border: none;
  border-radius: 12px;
  font-size: 18px;
  font-weight: bold;
  cursor: pointer;
  transition: background-color 0.3s ease, transform 0.2s ease;
  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.15);
}

.delete-btn:hover {
  background-color: #c1121f;     /* Darker red on hover */
  transform: scale(1.05);
}

.delete-btn:active {
  background-color: #a40813;
  transform: scale(1);
}

.box2 {
	background-image: url("images/profilebg.jpg");
	background-repeat: repeat-x;
	z-index: -1;
	grid-column: 1/51;
	grid-row: 4/30;
}

.image-box1 {
	width: 70px;
	height: 70px;
	margin-right: 20px;
	margin-left: 20px;
}

.box3 {
	background-image: url("images/profilebg.jpg");
	background-repeat: repeat-x;
	filter: blur(50px);
	z-index: 0;
	z-index: -1;
	grid-column: 10/41;
	grid-row: 5/17;
}

.box4 {
	grid-column: 10/40;
	grid-row: 4/5;
}

h1 {
	text-align: center;
	margin-top: 5px;
}

.formlayout {
	display: grid;
	grid-row-start: 6;
	grid-column-start: 14;
	grid-column-end: 36;
	grid-template-columns: repeat(1, 1fr);
	grid-auto-rows: 50px;
	grid-row-gap: 20px;
	padding: 10px;
}

input.form-input {
	width: 100%;
	height: 40px;
	padding: 5px 15px;
	font-size: 1rem;
	border: 1px solid #ccc;
	border-radius: 20px;
	outline: none;
	box-sizing: border-box;
}

input.form-input:focus {
	border-color: #5a9bd4;
	background-color: #f8faff;
}

input.submit-btn {
	width: 200px;
	height: 50px;
	border-radius: 25px;
	font-size: 1.2rem;
	background-color: #d9d9d9;
	border: 1px solid #aaa;
	cursor: pointer;
	margin: auto;
	display: block;
	transition: background 0.3s ease;
}

input.submit-btn:hover {
	background-color: #b0b0b0;
}

.nested {
	display: grid;
	grid-row-start: 6;
	grid-column-start: 14;
	grid-column-end: 36;
	grid-template-columns: repeat(1, 1fr);
	grid-auto-rows: 50px;
	grid-row-gap: 20px;
	padding: 10px;
}

.nested>div {
	display: grid;
	grid-template-columns: 50px 150px 1fr;
	align-items: center;
	border: 1px solid #ccc;
	padding: 10px 20px;
	border-radius: 10px;
	background: linear-gradient(to right, #ffffff, #e0f0ff);
	box-shadow: 0 0 5px rgba(0, 0, 0, 0.1);
}

.image-box2 {
	width: 35px;
	height: 35px;
	margin-right: 20px;
}

.para {
	font-size: large;
}

.box5 {
	grid-column: 20/38;
	grid-row: 13/14;
}

/*input {
	width: 150px;
	height: 50px;
	border-radius: 20px;
	margin-left: 210px;
	margin-top: 15px;
	font-size: larger;
	cursor: pointer;
}

input:hover {
	background-color: darkgrey;
}*/
</style>
<script src='main.js'></script>
<link rel="stylesheet" href="style.css" />
<link rel="stylesheet" href="footer.css" />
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
	<br>
	<br>

	<div class="container">

		<div class="box1">
			<div class="delete">
					<form action="delete" method="post">

						<input type = "hidden" name = "userId" value = "${user.userId}">
						<input type ="submit" value = "Delete Account" class="delete-btn"> 
					</form>
			</div>
		</div>
		<div></div>

		<div class="box2"></div>
		<div class="box3"></div>
		<div class="box4">
			<h1>Hello ${user.displayName}</h1>
		</div>

		<div class="formlayout">
			<form action="update" method="post">


				<div class="nested">

					<div>
						<img src="images/profile.png" alt="img" class="image-box2">
						<label class="para">Display Name:</label> <input type="text"
							name="displayName" value="${user.displayName}" class="form-input"
							required>
					</div>

					<div>
						<img src="images/call.png" alt="img" class="image-box2"> <label
							class="para">Contact No:</label> <input type="tel"
							name="phoneNumber" value="${user.phoneNumber}" class="form-input"
							required>
					</div>

					<div>
						<img src="images/email.png" alt="img" class="image-box2"> <label
							class="para">E-mail:</label> <input type="email" name="email"
							value="${user.email}" class="form-input" required>
					</div>

					<div>
						<img src="images/Address.png" alt="img" class="image-box2">
						<label class="para">User ID:</label> <input type="text"
							name="userId" value="${user.userId}" class="form-input" readonly>
					</div>

					<div>
						<img src="images/Address.png" alt="img" class="image-box2">
						<label class="para">Password:</label> <input type="password"
							name="password" value="${user.password}" class="form-input"
							required>
					</div>

				</div>

				<div class="box5">
					<input type="submit" value="Update" class="submit-btn">
				</div>

			</form>

		</div>




		<!--   -->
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