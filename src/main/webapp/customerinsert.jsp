<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>  
<!DOCTYPE html>  
<html>  
<head>  
<meta charset="UTF-8">  
<title>Insert title here</title>  
<style>
/* Google Font */
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap');

/* Global Styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Poppins', sans-serif;
}

body {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    background: linear-gradient(135deg, #667eea, #764ba2);
}

/* Form Container */
.form-container {
    width: 80%;
    max-width: 400px;
    background: rgba(255, 255, 255, 0.15);
    border-radius: 12px;
    padding: 30px;
    text-align: center;
    backdrop-filter: blur(10px);
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
    border: 1px solid rgba(255, 255, 255, 0.3);
}

/* Heading */
h1 {
    font-size: 24px;
    font-weight: 600;
    color: #fff;
    margin-bottom: 20px;
}

/* Form Styles */
form {
    display: flex;
    flex-direction: column;
    gap: 15px;
}

/* Input Fields */
input[type="text"],
input[type="password"] {
    width: 100%;
    padding: 12px;
    font-size: 14px;
    border-radius: 8px;
    border: 1px solid rgba(255, 255, 255, 0.3);
    background: rgba(255, 255, 255, 0.2);
    color: white;
    outline: none;
    transition: 0.3s;
}

input[type="text"]::placeholder,
input[type="password"]::placeholder {
    color: rgba(255, 255, 255, 0.7);
}

input[type="text"]:focus,
input[type="password"]:focus {
    background: rgba(255, 255, 255, 0.3);
}

/* Labels */
label {
    text-align: left;
    font-size: 14px;
    font-weight: 600;
    color: white;
}

/* Submit Button */
.btn {
    width: 100%;
    padding: 12px;
    font-size: 16px;
    font-weight: 600;
    background: #ff9800;
    color: white;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: 0.3s;
}

.btn:hover {
    background: #e68900;
}

/* Mobile Responsive */
@media (max-width: 600px) {
    .form-container {
        width: 90%;
        padding: 20px;
    }
}
</style> <!-- Link to external CSS -->  
</head>  
<body>  

<div class="form-container">  
    <h1>Register</h1>  
    <form action="CustomerInsert" method="post">  

        <label>Name:</label>  
        <input type="text" name="name" placeholder="Enter your full name">  

        <label>Email:</label>  
        <input type="text" name="email" placeholder="Enter your email">  

        <label>Phone:</label>  
        <input type="text" name="phone" placeholder="Enter your phone number">  

        <label>User Name:</label>  
        <input type="text" name="uid" placeholder="Choose a username">  

        <label>Password:</label>  
        <input type="password" name="pw" placeholder="Create a password">  

        <input type="submit" name="submit" value="Confirm" class="btn">  

    </form>  
</div>  

</body>  
</html>  
