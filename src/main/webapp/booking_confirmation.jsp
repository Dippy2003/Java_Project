<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Confirmation - ClearTours</title>
     <link rel="stylesheet" href="style.css" />
     <link rel="stylesheet" href="footer.css" />
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
       
        
        main {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        .confirmation-container {
            width: 100%;
            max-width: 900px;
            background-color: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
            display: flex;
            height: 75vh;
        }
        
        .confirmation-left {
            flex: 0 0 35%;
            background: linear-gradient(135deg, #3a7bd5 0%, #00d2ff 100%);
            color: white;
            padding: 40px 30px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        
        .brand {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .confirmation-title {
            margin-bottom: 15px;
            font-size: 28px;
            font-weight: 600;
        }
        
        .confirmation-message {
            font-size: 16px;
            opacity: 0.9;
            line-height: 1.5;
        }
        
        .confirmation-right {
            flex: 0 0 65%;
            padding: 40px;
            overflow-y: auto;
        }
        
        .success-header {
            display: flex;
            align-items: center;
            margin-bottom: 30px;
        }
        
        .success-icon {
            font-size: 42px;
            color: #4caf50;
            margin-right: 15px;
        }
        
        .confirmation-details {
            margin-bottom: 30px;
        }
        
        .confirmation-details h2 {
            font-size: 20px;
            color: #333;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }
        
        .detail-row {
            display: flex;
            margin-bottom: 15px;
            padding: 10px 0;
        }
        
        .detail-row:hover {
            background-color: #f9f9f9;
            border-radius: 8px;
        }
        
        .detail-label {
            font-weight: 600;
            width: 180px;
            color: #777;
        }
        
        .detail-value {
            flex: 1;
            color: #333;
            font-weight: 500;
        }
        
        .action-buttons {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-top: 30px;
        }
        
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 30px;
            font-size: 15px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }
        
        .btn i {
            margin-right: 8px;
        }
        
        .btn-primary {
            background-color: #3a7bd5;
            color: white;
        }
        
        .btn-primary:hover {
            background-color: #2a6ac5;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(58, 123, 213, 0.3);
        }
        
        .btn-secondary {
            background-color: #f0f0f0;
            color: #333;
        }
        
        .btn-secondary:hover {
            background-color: #e5e5e5;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }
        
        .note {
            margin-top: 25px;
            padding: 15px;
            background-color: #f8f9fa;
            border-left: 4px solid #3a7bd5;
            border-radius: 4px;
            font-size: 14px;
            color: #666;
        }
        
        @media (max-width: 768px) {
            .confirmation-container {
                flex-direction: column;
                height: auto;
            }
            
            .confirmation-left {
                flex: 0 0 auto;
                padding: 30px 20px;
            }
            
            .confirmation-right {
                flex: 0 0 auto;
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>
    <nav class="nav">
        <div class="nav-center">
            <a href="ClearTour_Home.jsp" class="logo">ClearTours</a>
            <ul class="nav-links">
                <li><a href="ClearTour_Home.jsp">Home</a></li>
                <li><a href="booking.jsp">Tours</a></li>
                <li><a href="Aboutus.jsp">About Us</a></li>
                <li><a href="ContactUs.jsp">Contact</a></li>
            </ul>
        </div>
        <div class="nav-right">
            <a href="logout" class="auth-btn signup-btn">
                <i class="fas fa-sign-out-alt"></i> Log Out
            </a>
        </div>
    </nav>

    <main>
        <div class="confirmation-container">
            <div class="confirmation-left">
                <div class="brand">
                    <h1 class="confirmation-title">Booking Confirmed!</h1>
                    <p class="confirmation-message">Thank you for choosing ClearTours. We're excited to be part of your travel journey!</p>
                </div>
                
                <div class="qr-code">
                    <!-- You can add a QR code image here -->
                    <div style="margin-top: 20px; text-align: center;">
                        <i class="fas fa-qrcode" style="font-size: 100px; opacity: 0.8;"></i>
                        <p style="margin-top: 10px; font-size: 14px;">Scan for mobile access</p>
                    </div>
                </div>
            </div>
            
            <div class="confirmation-right">
                <div class="success-header">
                    <i class="fas fa-check-circle success-icon"></i>
                    <div>
                        <h2 style="font-size: 24px; margin-bottom: 5px; color: #333;">Success!</h2>
                        <p style="color: #666;">Your adventure is confirmed and ready to go.</p>
                    </div>
                </div>
                
                <div class="confirmation-details">
                    <h2>Booking Details</h2>
                    
                    <div class="detail-row">
                        <div class="detail-label">Booking Reference:</div>
                        <div class="detail-value"><%= "BK" + System.currentTimeMillis() % 10000 %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Package:</div>
                        <div class="detail-value"><%= request.getAttribute("packageName") != null ? request.getAttribute("packageName") : "Not available" %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Customer Name:</div>
                        <div class="detail-value"><%= request.getAttribute("fullName") != null ? request.getAttribute("fullName") : "Not available" %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Travel Date:</div>
                        <div class="detail-value"><%= request.getAttribute("travelDate") != null ? request.getAttribute("travelDate") : "Not available" %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Total Amount:</div>
                        <div class="detail-value" style="font-weight: 700; color: #3a7bd5;">
                            LKR <%= request.getAttribute("totalPrice") != null ? String.format("%,.2f", Double.parseDouble((String)request.getAttribute("totalPrice"))) : "Not available" %>
                        </div>
                    </div>
                </div>
                
                <div class="note">
                    <p><i class="fas fa-info-circle" style="margin-right: 8px;"></i> A confirmation email has been sent to your registered email address with all the details.</p>
                </div>
                
                <div class="action-buttons">
                    <a href="profile.jsp" class="btn btn-primary"><i class="fas fa-home"></i> Return Home</a>
                    <a href="MyBookingsServlet" class="btn btn-secondary"><i class="fas fa-list"></i> My Bookings</a>
                    <button onclick="window.print()" class="btn btn-secondary"><i class="fas fa-print"></i> Print</button>
                </div>
            </div>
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
      </div>
    </div>
    
    <!-- Copyright Bar -->
    <div class="copyright-bar">
      <div class="copyright-container">
        <p>© 2025 Clear Tours. All rights reserved.</p>
      </div>
    </div>
  </footer>
    <script>
        // Optional confetti effect on load
        document.addEventListener('DOMContentLoaded', function() {
            // Success message
            setTimeout(function() {
                const successMessage = document.createElement('div');
                successMessage.style.position = 'fixed';
                successMessage.style.top = '20px';
                successMessage.style.left = '50%';
                successMessage.style.transform = 'translateX(-50%)';
                successMessage.style.backgroundColor = '#4caf50';
                successMessage.style.color = 'white';
                successMessage.style.padding = '15px 25px';
                successMessage.style.borderRadius = '30px';
                successMessage.style.boxShadow = '0 5px 15px rgba(0,0,0,0.2)';
                successMessage.style.zIndex = '1000';
                successMessage.innerHTML = '<i class="fas fa-check-circle" style="margin-right: 10px;"></i> Booking successfully confirmed!';
                
                document.body.appendChild(successMessage);
                
                setTimeout(function() {
                    successMessage.style.opacity = '0';
                    successMessage.style.transition = 'opacity 0.5s ease';
                    setTimeout(() => successMessage.remove(), 500);
                }, 3000);
            }, 500);
        });
    </script>
</body>
</html>