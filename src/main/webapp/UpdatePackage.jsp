<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
      <link rel="stylesheet" type="text/css" href="css/updatepackage.css">
      <link rel="stylesheet" type="text/css" href="style.css">
      <link rel="stylesheet" type="text/css" href="footer.css">
    <title>Update Package</title>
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
<%
    request.setCharacterEncoding("UTF-8");
    String PackageID = request.getParameter("id");
    String PackageName = request.getParameter("packageName");
    String Destination = request.getParameter("destination");
    String ImagePath = request.getParameter("imagePath");
    int DurationDays = Integer.parseInt(request.getParameter("durationDays"));
    String PackageType = request.getParameter("packageType");
    int nop = Integer.parseInt(request.getParameter("nop"));
    String transportType = request.getParameter("transportType");

    // Change to double to handle decimal values for price
    double PricePerPerson = Double.parseDouble(request.getParameter("pricePerPerson"));

    String Description = request.getParameter("description");
    String AvailableFrom = request.getParameter("availableFrom");
    String AvailableTo = request.getParameter("availableTo");
%>

<h2>Update tour Package</h2>
<form action="UpdatePackage" method="post" enctype="multipart/form-data">
    PackageID :<input type="text" name="ID" value="<%=PackageID%>" readonly><br>
    Package Name:<input type="text" name="PackageName" value="<%=PackageName%>" required><br>
    Package destination : <input type="text" name="Destination" value="<%=Destination%>" required><br>
    
    Current Image :<img src="<%=ImagePath%>" width="150" height="100" alt="Current image"><br>
    Image :<input type="hidden" name="existingImagePath" value="<%=ImagePath%>"><br>
    Upload New Image (optional): <input type="file" name="ImagePath" accept="image/*"><br><br>
    Duration Days : <input type="number" name="DurationDays" value="<%=DurationDays%>"><br>
    Package Type :<br><input type="text" name="PackageType" value="<%=PackageType%>"><br>
    Number of participants :<input type="number" name="nop" value="<%=nop%>"><br>
    Transport type :<input type="text" name="transportType" value="<%=transportType%>"><br>
    
    <!-- Updated to handle decimal prices -->
    Price per Person : <input type="number" name="PricePerPerson" step="0.01" min="0" value="<%=PricePerPerson%>" required><br>

    Description:<br><textarea name="Description" rows="4" cols="50"><%=Description%></textarea><br>
    Available from :<input type="date" name="AvailableFrom" value="<%=AvailableFrom%>"><br>
    Available to :<input type="date" name="AvailableTo" value="<%=AvailableTo%>"><br>

    <input type="submit" value="submit">
</form>
 
</body>
</html>
