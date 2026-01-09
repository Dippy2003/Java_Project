<%
    
    HttpSession sessio = request.getSession(false);

    
    if (session == null || session.getAttribute("user") == null) {
       
    	 response.sendRedirect("LoginNewjsp.jsp"); 
        return; 
    }
%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Your Package</title>
    <link rel="stylesheet" href="css/BookingPage.css">
     <link rel="stylesheet" href="style.css">
      <link rel="stylesheet" href="footer.css">
        <link rel="stylesheet" href="css/BookingForm.css">
    <style>
        
    </style>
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
        <a href="logout" class="auth-btn signup-btn">
            <i class="uil uil-user-plus"></i> Log Out
        </a>
    </div>
</nav>

<%
    // User info from session
    String fullName = (String) session.getAttribute("fullName");
    String email = (String) session.getAttribute("email");
    String phone = (String) session.getAttribute("phone");

    // Package details from request attributes
    String packageID = request.getParameter("packageID");
String packageName = request.getParameter("packageName");
String destination = request.getParameter("destination");
String duration = request.getParameter("duration");
String packageType = request.getParameter("packageType");
double basePrice = 0.0;
try {
    basePrice = Double.parseDouble(request.getParameter("basePrice"));
} catch (Exception e) { }

%>

<h1><i class="fas fa-umbrella-beach"></i> Book Your Dream Vacation</h1>

<div class="booking-form">
    <div class="booking-progress">
        <div class="progress-step active">
            <span class="step-number">1</span>
            <span class="step-label">Package Selection</span>
        </div>
        <div class="progress-step active">
            <span class="step-number">2</span>
            <span class="step-label">Booking Details</span>
        </div>
        <div class="progress-step">
            <span class="step-number">3</span>
            <span class="step-label">Payment</span>
        </div>
        <div class="progress-step">
            <span class="step-number">4</span>
            <span class="step-label">Confirmation</span>
        </div>
    </div>

    <div class="booking-header">
        <h2>Package: <%= packageName %></h2>
        <p><i class="fas fa-map-marker-alt"></i> <strong>Destination:</strong> <%= destination %></p>
        <p><i class="fas fa-clock"></i> <strong>Duration:</strong> <%= duration %> days</p>
        <p><i class="fas fa-tag"></i> <strong>Package Type:</strong> <%= packageType %></p>
        <p><i class="fas fa-money-bill-wave"></i> <strong>Base Price per Person:</strong> LKR <%= String.format("%,.2f", basePrice) %></p>
    </div>

    <div class="booking-body">
        <form action="PackageBookingServlet" method="POST" id="bookingForm">
            <input type="hidden" name="packageID" value="<%= packageID %>" />
            <input type="hidden" name="packageName" value="<%= packageName %>" />
            <input type="hidden" name="basePrice" value="<%= basePrice %>" />

            <div class="booking-section">
                <h2><i class="fas fa-user-circle"></i> Personal Information</h2>
                <div class="form-row">
                    <div class="form-col">
                        <div class="form-group">
                            <label for="fullName">Full Name</label>
                            <input
                                type="text"
                                id="fullName"
                                name="fullName"
                                class="form-control"
                                value="<%= fullName %>"
                                readonly
                                required
                            />
                        </div>
                    </div>
                    <div class="form-col">
                        <div class="form-group">
                            <label for="email">Email Address</label>
                            <input
                                type="email"
                                id="email"
                                name="email"
                                class="form-control"
                                value="<%= email %>"
                                required
                            />
                        </div>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-col">
                        <div class="form-group">
                            <label for="phone">Phone Number</label>
                            <input
                                type="tel"
                                id="phone"
                                name="phone"
                                class="form-control"
                                value="<%= phone %>"
                                required
                            />
                        </div>
                    </div>
                    <div class="form-col">
                        <div class="form-group">
                            <label for="travelDate">Travel Date</label>
                            <input type="date" id="travelDate" name="travelDate" class="form-control" required />
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="booking-section">
                <h2><i class="fas fa-users"></i> Travelers Information</h2>
                <div class="form-row">
                    <div class="form-col">
                        <div class="form-group">
                            <label for="numberOfAdults">Number of Adults</label>
                            <input type="number" id="numberOfAdults" name="numberOfAdults" min="1" value="1" class="form-control" required onchange="updatePrice()">
                        </div>
                    </div>
                    <div class="form-col">
                        <div class="form-group">
                            <label for="numberOfChildren">Number of Children (Ages 2-12)</label>
                            <input type="number" id="numberOfChildren" name="numberOfChildren" min="0" value="0" class="form-control" onchange="updatePrice()">
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="booking-section">
                <h2><i class="fas fa-concierge-bell"></i> Package Customization</h2>
                <div class="form-row">
                    <div class="form-col">
                        <div class="form-group">
                            <label for="accommodationType">Accommodation Type</label>
                            <select id="accommodationType" name="accommodationType" class="form-control" onchange="updatePrice()">
                                <option value="standard" data-factor="1.0">Standard (included in base price)</option>
                                <option value="deluxe" data-factor="1.3">Deluxe (+30%)</option>
                                <option value="luxury" data-factor="1.8">Luxury (+80%)</option>
                            </select>
                        </div>
                    </div>
                    <div class="form-col">
                        <div class="form-group">
                            <label for="transportType">Transportation</label>
                            <select id="transportType" name="transportType" class="form-control" onchange="updatePrice()">
                                <option value="shared" data-price="0">Shared Transport (included in base price)</option>
                                <option value="private" data-price="15000">Private Transport (+LKR 15,000)</option>
                            </select>
                        </div>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-col">
                        <div class="form-group">
                            <label for="mealPlan">Meal Plan</label>
                            <select id="mealPlan" name="mealPlan" class="form-control" onchange="updatePrice()">
                                <option value="breakfast" data-factor="1.0">Breakfast Only (included in base price)</option>
                                <option value="halfboard" data-factor="1.15">Half Board (+15%)</option>
                                <option value="fullboard" data-factor="1.25">Full Board (+25%)</option>
                                <option value="allinclusive" data-factor="1.4">All Inclusive (+40%)</option>
                            </select>
                        </div>
                    </div>
                </div>
                
                <div class="form-group">
                    <label>Additional Services</label>
                    <div class="checkbox-group">
                        <div class="checkbox-item">
                            <input type="checkbox" id="guidedTour" name="additionalServices" value="guidedTour" data-price="7500" onchange="updatePrice()">
                            <label for="guidedTour">Guided Tour <span class="service-price">(+LKR 7,500)</span></label>
                        </div>
                        <div class="checkbox-item">
                            <input type="checkbox" id="airportPickup" name="additionalServices" value="airportPickup" data-price="5000" onchange="updatePrice()">
                            <label for="airportPickup">Airport Pickup & Drop-off <span class="service-price">(+LKR 5,000)</span></label>
                        </div>
                        <div class="checkbox-item">
                            <input type="checkbox" id="spa" name="additionalServices" value="spa" data-price="10000" onchange="updatePrice()">
                            <label for="spa">Spa Package <span class="service-price">(+LKR 10,000)</span></label>
                        </div>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="specialRequests">Special Requests/Notes</label>
                    <textarea id="specialRequests" name="specialRequests" class="form-control" rows="4" placeholder="Do you have any special requests or dietary requirements?"></textarea>
                </div>
            </div>
            
            <div class="price-summary">
                <h3><i class="fas fa-receipt"></i> Price Summary</h3>
                <div class="price-item">
                    <span class="price-label">Base Price:</span>
                    <span>LKR <span id="basePrice"><%= String.format("%,.2f", basePrice) %></span></span>
                </div>
                <div class="price-item">
                    <span class="price-label">Accommodation:</span>
                    <span>LKR <span id="accommodationPrice">0.00</span></span>
                </div>
                <div class="price-item">
                    <span class="price-label">Meal Plan:</span>
                    <span>LKR <span id="mealPrice">0.00</span></span>
                </div>
                <div class="price-item">
                    <span class="price-label">Transportation:</span>
                    <span>LKR <span id="transportPrice">0.00</span></span>
                </div>
                <div class="price-item">
                    <span class="price-label">Additional Services:</span>
                    <span>LKR <span id="additionalPrice">0.00</span></span>
                </div>
                <div class="price-item total-price">
                    <span class="price-label">Total Price:</span>
                    <span>LKR <span id="totalPrice"><%= String.format("%,.2f", basePrice) %></span></span>
                </div>
                <input type="hidden" name="calculatedTotalPrice" id="calculatedTotalPrice" value="<%= basePrice %>">
            </div>
            
            <button type="submit" class="submit-btn">
                <i class="fas fa-check-circle"></i> Confirm Booking
            </button>
        </form>

        <a href="javascript:history.back()" class="back-link"><i class="fas fa-arrow-left"></i> Back to Packages</a>
    </div>
</div>


<script>
    function updatePrice() {
        // Get base values
        let basePrice = <%= basePrice %>;
        const adults = parseInt(document.getElementById('numberOfAdults').value) || 0;
        const children = parseInt(document.getElementById('numberOfChildren').value) || 0;
        
        // Calculate per person prices
        let adultTotalPrice = basePrice * adults;
        let childrenTotalPrice = basePrice * 0.6 * children; // Children pay 60% of adult price
        
        // Get accommodation factor
        const accommodationSelect = document.getElementById('accommodationType');
        const accommodationFactor = parseFloat(accommodationSelect.options[accommodationSelect.selectedIndex].getAttribute('data-factor'));
        
        // Calculate accommodation price
        const accommodationPrice = (adultTotalPrice + childrenTotalPrice) * (accommodationFactor - 1);
        document.getElementById('accommodationPrice').textContent = accommodationPrice.toLocaleString('en-US', {minimumFractionDigits: 2, maximumFractionDigits: 2});
        
        // Get meal plan factor
        const mealSelect = document.getElementById('mealPlan');
        const mealFactor = parseFloat(mealSelect.options[mealSelect.selectedIndex].getAttribute('data-factor'));
        
        // Calculate meal plan price
        const mealPrice = (adultTotalPrice + childrenTotalPrice) * (mealFactor - 1);
        document.getElementById('mealPrice').textContent = mealPrice.toLocaleString('en-US', {minimumFractionDigits: 2, maximumFractionDigits: 2});
        
        // Get transport price
        const transportSelect = document.getElementById('transportType');
        const transportPrice = parseFloat(transportSelect.options[transportSelect.selectedIndex].getAttribute('data-price'));
        document.getElementById('transportPrice').textContent = transportPrice.toLocaleString('en-US', {minimumFractionDigits: 2, maximumFractionDigits: 2});
        
        // Get additional services price
        let additionalPrice = 0;
        const checkboxes = document.querySelectorAll('input[name="additionalServices"]:checked');
        checkboxes.forEach(checkbox => {
            additionalPrice += parseFloat(checkbox.getAttribute('data-price'));
        });
        document.getElementById('additionalPrice').textContent = additionalPrice.toLocaleString('en-US', {minimumFractionDigits: 2, maximumFractionDigits: 2});
        
        // Calculate total price
        const totalPrice = 
            (adultTotalPrice + childrenTotalPrice) * accommodationFactor * mealFactor + 
            transportPrice + 
            additionalPrice;
            
        document.getElementById('totalPrice').textContent = totalPrice.toLocaleString('en-US', {minimumFractionDigits: 2, maximumFractionDigits: 2});
        document.getElementById('calculatedTotalPrice').value = totalPrice.toFixed(2);
    }
    
    // Set min date for travel date to today
    const today = new Date();
    const dd = String(today.getDate()).padStart(2, '0');
    const mm = String(today.getMonth() + 1).padStart(2, '0');
    const yyyy = today.getFullYear();
    const todayStr = yyyy + '-' + mm + '-' + dd;
    document.getElementById('travelDate').min = todayStr;
    
    // Initialize price calculation
    window.onload = updatePrice;
</script>

</body>
</html>