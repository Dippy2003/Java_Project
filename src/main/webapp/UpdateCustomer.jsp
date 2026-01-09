<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
    height: 100vh; /* Full screen height */
    background: linear-gradient(135deg, #667eea, #764ba2);
}

/* Form Container */
.form-container {
    width: 60%;
    max-width: 600px;
    background: rgba(255, 255, 255, 0.15);
    border-radius: 12px;
    padding: 20px;
    backdrop-filter: blur(10px);
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
    border: 1px solid rgba(255, 255, 255, 0.3);
}

/* Heading */
h1 {
    font-size: 20px;
    font-weight: 600;
    color: #fff;
    text-align: center;
    margin-bottom: 10px;
}

/* Form Grid Layout */
form {
    display: grid;
    grid-template-columns: 1fr 1fr; /* Two columns */
    gap: 10px 15px; /* Space between rows and columns */
    align-items: center;
}

/* Labels */
label {
    font-size: 14px;
    font-weight: 600;
    color: white;
    text-align: right;
}

/* Input Fields */
input[type="text"],
input[type="password"] {
    width: 100%;
    padding: 8px;
    font-size: 14px;
    border-radius: 5px;
    border: 1px solid rgba(255, 255, 255, 0.3);
    background: rgba(255, 255, 255, 0.2);
    color: white;
    outline: none;
    transition: 0.3s;
}

/* Placeholder Text */
input::placeholder {
    color: rgba(255, 255, 255, 0.7);
}

input:focus {
    background: rgba(255, 255, 255, 0.3);
}

/* Buttons */
.form-buttons {
    grid-column: span 2; /* Make buttons take full width */
    display: flex;
    justify-content: center;
    gap: 10px;
    margin-top: 10px;
}

.btn {
    padding: 8px 20px;
    font-size: 14px;
    font-weight: 600;
    text-transform: uppercase;
    background: linear-gradient(135deg, #ff9800, #ff5722);
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    transition: all 0.3s ease-in-out;
}

.btn:hover {
    transform: scale(1.05);
    background: linear-gradient(135deg, #ff5722, #ff9800);
}

/* Mobile Responsive */
@media (max-width: 600px) {
    .form-container {
        width: 90%;
        padding: 15px;
    }
    
    form {
        grid-template-columns: 1fr; /* Single column for smaller screens */
    }

    label {
        text-align: left;
    }

    .form-buttons {
        flex-direction: column;
        gap: 5px;
    }
}

</style>
</head>
<body>  

<div class="form-container">  
    <h1>Update Customer Details</h1>  

    <%
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String username = request.getParameter("uname");
    %>

    <form action="UpdateCustomerServlet" method="post">  

        <label>Customer ID:</label>  
        <input type="text" name="cusid" value="<%=id%>" readonly>  

        <label>Name:</label>  
        <input type="text" name="name" value="<%=name%>">  

        <label>Phone No:</label>  
        <input type="text" name="phone" value="<%=phone%>">  

        <label>Email:</label>  
        <input type="text" name="email" value="<%=email%>">  

        <label>User Name:</label>  
        <input type="text" name="uname" value="<%=username%>">  

        <label>Password:</label>  
        <input type="password" name="pass" value="">  

        <div class="form-buttons">
            <input type="submit" name="submit" value="Update" class="btn">  
        </div>

    </form>  
</div>  

</body>  
</html> 