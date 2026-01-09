<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style type="text/css">
body {
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
	background-image: url("images/backgroundlogin.jpg");
	background-size: cover;
}

.box {
	background-color: white;
	padding: 30px;
	border-radius: 8px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
	max-width: 400px;
	width: 100%;
	margin-left: 50px;
}

.input-box {
	margin-bottom: 19px;
}

.input-box label {
	display: block;
	margin-bottom: 8px;
}

.input-box  input {
	width: 90%;
	padding: 12px;
	border: 1px solid #808080;
	border-radius: 4px;
}

.signin-link {
	text-decoration: none;
}

.signin-link a:hover {
	cursor: pointer;
}

.login-btn {
	width: 20%;
	padding: 12px;
	float: right;
	background-color: #1797e0;
	color: white;
	border: none;
	border-radius: 4px;
	cursor: pointer;
}

.login-btn:hover {
	background-color: #086f78;
}

.image-box {
	text-align: left;
	margin-top: 100px;
}

.image-size {
	width: 400px;
	height: 400px;
	transform: rotate(340deg);
}

.image-text {
	font-size: 40px;
}

h2 {
	font-family: Verdana, Geneva, Tahoma, sans-serif;
	font-size: 35px;
}
</style>
</head>
<body>

	<div class="image-box">
		<p class="image-text">
			Most Trustworthy tourguide <br> platform in Sri Lanka.
		</p>
		<img src="images/hourglass.png" alt="hourglass" class="image-size">
	</div>

	<div class="box">
		<h2>Sign in to BookaTour</h2>

		<div class="signin-link">
			<p>
				New User ? <a href="registration.jsp"> <b> Create an account</b></a>
			</p>
		</div>


		<form action="LoginUserServlet" method="post">
			<div class="input-box">
				Username* <input type="text" name="userId" required>
			</div>
			<div class="input-box">
				Password <input type="password" name="password" required>
			</div>
			<input type="submit" name="submit" value="login">
		</form>
	</div>
</body>
</html>