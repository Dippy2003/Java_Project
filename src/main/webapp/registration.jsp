<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Account</title>

<script>
	function validate(event) {
		event.preventDefault();

		let valid = true;

		// Password check
		var pword1 = document.getElementById("password").value;
		var pword2 = document.getElementById("confirm-password").value;

		if (pword1 !== pword2) {
			alert("Passwords do not match.");
			valid = false;
		}

		// Phone number check
		var num = document.getElementById("phoneNumber").value;

		if (isNaN(num)) {
			alert("Please enter a valid phone number.");
			valid = false;
		} else if (num.length !== 10) {
			alert("Phone number must be exactly 10 digits.");
			valid = false;
		}

		// If all checks passed, submit the form
		if (valid) {
			event.target.submit();
		}
	}
</script>

<%
    String errorMessage = (String) request.getAttribute("errorMessage");
    if (errorMessage != null) {
%>
<script>
    alert("<%= errorMessage %>");
</script>
<%
    }
%>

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
	padding: 2rem;
	border-radius: 8px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
	max-width: 400px;
	width: 100%;
	margin-left: 50px;
}

.input-box {
	margin-bottom: 1.2rem;
}

.input-box label {
	display: block;
	margin-bottom: 0.5rem;
}

.input-box  input {
	width: 90%;
	padding: 0.75rem;
	border: 1px solid #808080;
	border-radius: 4px;
}

.login-btn {
	width: 40%;
	padding: 0.75rem;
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
  #loadingOverlay {
    position: fixed;
    top: 0; left: 0; right: 0; bottom: 0;
    background: rgba(255,255,255,0.95);
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 9999;
    transition: opacity 0.3s ease;
  }
  #loadingOverlay.hidden {
    opacity: 0;
    pointer-events: none;
  }
  .loader {
    display: flex;
    gap: 12px;
  }
  .loader span {
    display: block;
    width: 16px;
    height: 16px;
    background: linear-gradient(135deg, #1A2980, #26D0CE);
    border-radius: 50%;
    animation: bounce 0.6s infinite ease-in-out;
  }
  .loader span:nth-child(2) {
    animation-delay: 0.2s;
  }
  .loader span:nth-child(3) {
    animation-delay: 0.4s;
  }
  @keyframes bounce {
    0%, 80%, 100% {
      transform: scale(0);
      opacity: 0.3;
    }
    40% {
      transform: scale(1);
      opacity: 1;
    }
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
	<div class="image-box">
		<p class="image-text">
			The Most Trustworthy tour-guide <br> platform in Sri Lanka.
		</p>
		<img src="images/hourglass.png" alt="hourglass" class="image-size">
	</div>

	<div class="box">
		<h2>Create an account</h2>

		<form action="insert" method="post" onsubmit="validate(event)">
			<div class="input-box">
				UserId* <input type="text" name="userId" id="userId" required>
			</div>

			<div class="input-box">
				Display Name* <input type="text" name="displayName" id="displayName" required>
			</div>

			<div class="input-box">
				Email* <input type="email" name="email" id="email" required>
			</div>

			<div class="input-box">
				Phone Number* <input type="text" name="phoneNumber" id="phoneNumber" required>
			</div>

			<div class="input-box">
				Password* <input type="password" name="password" id="password" required>
			</div>

			<div class="input-box">
				<label for="confirm-password">Confirm Password*</label>
				<input type="password" name="confirm-password" id="confirm-password" required>
			</div>

			<input type="checkbox" name="agreement" required> I agree
			that I have read and accepted the <b>Terms and Conditions</b> and <b>Privacy Policy</b>.<br>

			<button type="submit" class="login-btn">Create Account</button>

		</form>
	</div>
</body>
</html>
