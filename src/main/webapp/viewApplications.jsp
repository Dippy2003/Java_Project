<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*,java.util.*" %>
<%@ page import="com.customer.DBConnect" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tour Guide Applications | ClearTours</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css">
    <link rel="stylesheet" href="style.css" />
    <link rel="stylesheet" href="css/GuideApplication.css" />
    <link rel="stylesheet" href="footer.css" />
     <style>
 
 .container {
  max-width: 1500px;
  margin: 80px auto 30px;
  background: rgba(255, 255, 255, 0.92);
  padding: 30px;
  border-radius: 12px;
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.2);
  animation: fadeIn 0.8s ease forwards;
 
}
  .cancel-btn {
  padding: 8px 16px;
  background-color: #d9534f; 
  color: white;
  border: 2px solid #d9534f;
  border-radius: 6px;
  font-weight: 600;
  font-size: 1rem;
  cursor: pointer;
  transition: background-color 0.25s ease, border-color 0.25s ease;
  display: inline-flex;
  align-items: center;
  gap: 6px;
}

.cancel-btn:hover {
  background-color: #b24040; 
  border-color: #b24040;
  color: white; 
}

.cancel-btn i {
  font-size: 1.1em;
}

</style>
</head>
<body>

	<!-- Loading overlay -->
		<div id="loadingOverlay">
		  <div class="loader">
		    <span></span>
		    <span></span>
		    <span></span>
		  </div>
		</div>
	<script>
		window.addEventListener('load', () => {
		 const overlay = document.getElementById('loadingOverlay');
		 overlay.classList.add('hidden');
		 setTimeout(() => overlay.style.display = 'none', 300);
			  });
    </script>
    <!-- Navigation Menu -->
    <nav class="nav">
        <div class="nav-center">
            <i class="fas fa-bars navOpenBtn"></i>
            <a href="ClearTour_Home.jsp" class="logo">ClearTours</a>
            <ul class="nav-links">
                <i class="fas fa-times navCloseBtn"></i>
               <li><a href="ClearTour_Home1.jsp">Home</a></li>
                <li><a href="booking.jsp">Tours</a></li>
                <li><a href="Aboutus.jsp">About Us</a></li>
                <li><a href="ContactUs.jsp">Contact</a></li>
            </ul>
        </div>
        <div class="nav-right">
            <div class="auth-buttons">
                <a href="logout" class="auth-btn signup-btn">
                    <i class="fas fa-sign-out-alt"></i>
                    Log Out
                </a>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container">
     <div class="auth-buttons">
          <button type="button" class="cancel-btn" onclick="window.location.href='Admin_Dashboard.jsp'">
              <i class="uil uil-times"></i> Go Back
          </button>
           
          </div>
        <h1>Tour Guide Applications</h1>
        
        <div class="table-wrapper">
        <%-- Show error message if exists --%>
        <c:if test="${not empty errorMessage}">
            <div style="color:red; text-align:center;">${errorMessage}</div>
        </c:if>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Languages</th>
                    <th>Experience</th>
                    <th>Specialties</th>
                    <th>About</th>
                    <th>Resume</th>
                    <th>Applied On</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
            <%
                Connection conn = null;
                PreparedStatement ps = null;
                ResultSet rs = null;

                try {
                    conn = DBConnect.getConnection();
                    String sql = "SELECT * FROM tour_guide_applications ORDER BY application_date DESC";
                    ps = conn.prepareStatement(sql);
                    rs = ps.executeQuery();

                    while (rs.next()) {
            %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("full_name") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("phone") %></td>
                    <td><%= rs.getString("languages_spoken") %></td>
                    <td><%= rs.getString("experience_level") %></td>
                    <td><%= rs.getString("specialties") %></td>
                    <td><%= rs.getString("about") %></td>
                    <td>
                        <%
                            String resume = rs.getString("resume_path");
                            if (resume != null && !resume.isEmpty()) {
                        %>
                        <a href="uploads/<%= resume %>" target="_blank">
                            <i class="fas fa-file-alt"></i> View
                        </a>
                        <%
                            } else {
                                out.print("<span class='no-file'>No resume</span>");
                            }
                        %>
                    </td>
                    <td><%= rs.getTimestamp("application_date") %></td>
                    <td>
                        <form method="post" action="DeleteApplicationServlet" class="delete-form" onsubmit="return confirm('Are you sure you want to delete this application?');">
                            <input type="hidden" name="applicationId" value="<%= rs.getInt("id") %>"/>
                            <button type="submit"><i class="fas fa-trash-alt"></i></button>
                        </form>
                    </td>
                </tr>
            <%
                    }
                } catch (Exception e) {
                    out.print("<tr><td colspan='11' style='color:red; text-align:center;'>Error: " + e.getMessage() + "</td></tr>");
                } finally {
                    if (rs != null) try { rs.close(); } catch(Exception e) {}
                    if (ps != null) try { ps.close(); } catch(Exception e) {}
                    if (conn != null) try { conn.close(); } catch(Exception e) {}
                }
            %>
            </tbody>
        </table>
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
      </div>
    </div>
    
    <!-- Copyright Bar -->
    <div class="copyright-bar">
      <div class="copyright-container">
        <p>© 2025 Clear Tours. All rights reserved.</p>
      </div>
    </div>
  </footer>

    <!-- JavaScript for responsive navigation -->
    <script>
        const nav = document.querySelector(".nav");
        const navOpenBtn = document.querySelector(".navOpenBtn");
        const navCloseBtn = document.querySelector(".navCloseBtn");

        navOpenBtn.addEventListener("click", () => {
            nav.classList.add("openNav");
        });

        navCloseBtn.addEventListener("click", () => {
            nav.classList.remove("openNav");
        });

        // Add scroll effect
        window.addEventListener("scroll", () => {
            if (window.scrollY > 50) {
                nav.classList.add("scrolled");
            } else {
                nav.classList.remove("scrolled");
            }
        });
    </script>
</body>
</html>