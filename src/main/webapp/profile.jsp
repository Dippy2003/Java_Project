<%
    
    HttpSession sessio = request.getSession(false);

    
    if (session == null || session.getAttribute("user") == null) {
       
        response.sendRedirect("LoginNewjsp.jsp"); 
        return; 
    }
%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<!DOCTYPE html>
<html>
<head>
<meta charset='utf-8'>
<title>Profile</title>
<meta name='viewport' content='width=device-width, initial-scale=1'>
<style>
.container {
	display: grid;
	grid-template-columns: repeat(50, 1fr);
	grid-template-rows: repeat(24, 50px);
	
}

.box1 {
	background-color: #11dfdf;
	grid-column: 1/51;
	grid-row: 1/4;
	display: flex;
	align-items: center;
	justify-content: space-between;
	padding: 50px;
}

#align {
	display: flex;
	align-items: center;
	justify-content: center;
}

button {
	background-color: #11dfdf;
	border-radius: 50px;
	width: 100px;
	height: 100px;
	cursor: pointer;
	font-size: 20px;
	font-weight: bold;
}

button:hover {
	background-color: #1797e0;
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
	grid-row: 6/7;
}

h1 {
	text-align: center;
}

.nested {
	display: grid;
	grid-row-start: 8;
	grid-column-start: 14;
	grid-column-end: 36;
	grid-template-columns: repeat(1, 1fr);
	grid-auto-rows: 50px;
	grid-row-gap: 20px;
	padding: 10px;
}

.nested>div {
	display: flex;
	align-items: center;
	border: 1px solid black;
	padding: 20px;
}

.image-box2 {
	width: 35px;
	height: 35px;
	margin-right: 20px;
}

.para {
	font-size: large;
}

.box6 {
	background-color: #11dfdf;;
	grid-column: 1/51;
	grid-row: 18/24;
}

.box7 {
	grid-column: 12/19;
	grid-row: 19/23;
	border-radius: 40px;
	box-shadow: 0 30px 30px rgba(0, 0, 0, 0.1);
	transition: transform 0.3s ease;
	overflow: hidden;
}

.box7 img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	border-radius: inherit;
	z-index: 0;
}

.box7-text {
	color: aliceblue;
	grid-column: 12/19;
	grid-row: 20/21;
	z-index: 0;
}

.box7-text p {
	font-size: 30px;
	text-align: center;
	color: black;
	font-weight: bolder;
}

.box8 {
	grid-column: 22/29;
	grid-row: 19/23;
	border-radius: 40px;
	box-shadow: 0 30px 30px rgba(0, 0, 0, 0.1);
	transition: transform 0.3s ease;
	overflow: hidden;
}

.box8 img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	border-radius: inherit;
	z-index: 0;
}

.box8-text {
	color: aliceblue;
	grid-column: 22/29;
	grid-row: 20/21;
	z-index: 0;
}

.box8-text p {
	font-size: 30px;
	text-align: center;
	color: black;
	font-weight: bolder;
}

.box9 {
	grid-column: 32/39;
	grid-row: 19/23;
	border-radius: 40px;
	box-shadow: 0 30px 30px rgba(0, 0, 0, 0.1);
	transition: transform 0.3s ease;
	overflow: hidden;
}

.box9 img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	border-radius: inherit;
}

.box9-text {
	color: aliceblue;
	grid-column: 32/39;
	grid-row: 20/21;
	z-index: 0;
}

.box9-text p {
	font-size: 30px;
	text-align: center;
	color: black;
	font-weight: bolder;
}

.box7:hover {
	transform: translateY(-10px);
}

.box8:hover {
	transform: translateY(-10px);
}

.box9:hover {
	transform: translateY(-10px);
}

a {
	color: black;
	font-size: large;
	text-decoration: none;
}
</style>
<script src='main.js'></script>
</head>

<body>



<head>
    <meta charset="UTF-8">
    <title>Profile</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        /* Your existing CSS styles */
    </style>
     <link rel="stylesheet" href="style.css" />
</head>

<body>
 <nav class="nav">
        <div class="nav-center">
          <i class="uil uil-bars navOpenBtn"></i>
          <a href="ClearTour_Home.jsp" class="logo">ClearTours</a>
          <ul class="nav-links">
            <i class="uil uil-times navCloseBtn"></i>
           
            <li><a href="ClearTour_Home1.jsp">Home</a></li>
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
    <div class="container">
        <div class="box1">
            <div id="align">
                <!-- Using JSTL to generate the URL dynamically -->
                <a href="<c:url value='/UpdateUserPage?userId=${user.userId}' />">
                    <img src="images/Edit.png" alt="img" class="image-box1">
                </a>
                <h1>${user.userId}</h1>
            </div>
           
        </div>

        <div class="box4">
            <h1><span id="greeting">Hello</span> ${user.displayName}</h1>
        </div>

        <script type="text/javascript">
            var d = document.getElementById("greeting");
            var time = new Date().getHours();

            if (time < 12) {
                d.textContent = 'Good Morning';
            } else if (time >= 12 && time < 16) {
                d.textContent = 'Good Afternoon';
            } else if (time >= 16 && time < 20) {
                d.textContent = 'Good Evening';
            } else {
                d.textContent = 'Welcome';
            }
        </script>

        <div class="nested">
            <div>
                <img src="images/profile.png" alt="img" class="image-box2">
                <p class="para">Display Name: ${user.displayName}</p>
            </div>

            <div>
                <img src="images/call.png" alt="img" class="image-box2">
                <p class="para">Contact No: ${user.phoneNumber}</p>
            </div>

            <div>
                <img src="images/email.png" alt="img" class="image-box2">
                <p class="para">E-mail: ${user.email}</p>
            </div>

            <div>
                <img src="images/Address.png" alt="img" class="image-box2">
                <p class="para">User ID: ${user.userId}</p>
            </div>
        </div>
    </div>
    <footer> </footer>
</body>
</html>

	<footer> </footer>

</body>
</html>