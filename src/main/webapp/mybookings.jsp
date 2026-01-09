<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.booking.Booking" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Bookings</title>
        <link rel="stylesheet" href="style.css" />
           <link rel="stylesheet" href="css/mybooking.css" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
   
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
        <header>
            <h1>Hey Your Bookings</h1>
        </header>
        
        <%
        List<Booking> bookings = (List<Booking>) request.getAttribute("bookingsList");
        
        if (bookings == null || bookings.isEmpty()) {
        %>
            <div class="no-bookings">
                <p>You don't have any bookings yet. Start planning your next adventure!</p>
            </div>
        <%
        } else {
        %>
            <div class="bookings-grid">
            <%
            for (Booking b : bookings) {
            %>
                <div class="booking-card">
                    <div class="card-header">
                        <h2>Booking #<%= b.getPackageId() %></h2>
                        <span class="booking-id">ID: <%= b.getBookingId() %></span>
                    </div>
                    
                    <div class="card-body">
                        <div class="info-group">
                            <div class="info-title">Customer</div>
                            <div class="info-content"><%= b.getCustomerName() %></div>
                        </div>
                        
                        <div class="info-group">
                            <div class="info-title">Contact</div>
                            <div class="info-content">
                                <%= b.getEmail() %><br>
                                <%= b.getPhone() %>
                            </div>
                        </div>
                        
                        <div class="divider"></div>
                        
                        <div class="info-group">
                            <div class="info-title">Travel Details</div>
                            <div class="info-content">
                                <span class="travel-date"><%= b.getTravelDate() %></span><br>
                                Adults: <%= b.getAdults() %> | Children: <%= b.getChildren() %>
                            </div>
                        </div>
                        
                        <div class="info-group">
                            <div class="info-title">Accommodations</div>
                            <div class="info-content"><%= b.getAccommodationType() %></div>
                        </div>
                        
                        <div class="divider"></div>
                        
                        <div class="info-group">
                            <div class="info-title">Transport</div>
                            <div class="info-content"><%= b.getTransportType() %></div>
                        </div>
                        
                        <div class="info-group">
                            <div class="info-title">Meal Plan</div>
                            <div class="info-content"><%= b.getMealPlan() %></div>
                        </div>
                        
                        <% if (b.getAdditionalServices() != null && !b.getAdditionalServices().isEmpty()) { %>
                        <div class="info-group">
                            <div class="info-title">Additional Services</div>
                            <div class="info-content"><%= b.getAdditionalServices() %></div>
                        </div>
                        <% } %>
                        
                        <% if (b.getSpecialRequests() != null && !b.getSpecialRequests().isEmpty()) { %>
                        <div class="info-group">
                            <div class="info-title">Special Requests</div>
                            <div class="info-content"><%= b.getSpecialRequests() %></div>
                        </div>
                        <% } %>
                    </div>
                    
                    <div class="card-footer">
                        <div class="price">$<%= b.getTotalPrice() %></div>
                        <div class="date">Booked on <%= b.getBookingDate() %></div>
                    </div>
                </div>
            <%
            }
            %>
            </div>
        <%
        }
        %>
    </div>
</body>
</html>