<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<jsp:include page="header.jsp" />

	<%
	String message = "";
	String messageType = "";

	if ("POST".equalsIgnoreCase(request.getMethod())) {
		String fullName = request.getParameter("full_name");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String phone = request.getParameter("phone");
		String address = request.getParameter("address");

		if (fullName != null && !fullName.isEmpty() && email != null && email.contains("@") && password != null
		&& password.length() >= 6) {

			java.util.Map<String, String> userData = new java.util.HashMap<String, String>();
			userData.put("fullName", fullName);
			userData.put("email", email);
			userData.put("password", password);
			userData.put("phone", phone);
			userData.put("address", address);
			userData.put("role", "client");

			java.util.Map<String, java.util.Map<String, String>> allUsers = (java.util.Map<String, java.util.Map<String, String>>) application
			.getAttribute("allUsers");
			if (allUsers == null) {
		allUsers = new java.util.HashMap<String, java.util.Map<String, String>>();
			}

			if (allUsers.containsKey(email)) {
		message = "Email already registered. Please use a different email or login.";
		messageType = "error";
			} else {
		allUsers.put(email, userData);
		application.setAttribute("allUsers", allUsers);

		message = "Registration successful! Redirecting to login...";
		messageType = "success";
		response.setHeader("Refresh", "2;URL=login.jsp");
			}
		} else {
			message = "Please fill in all required fields correctly.";
			messageType = "error";
		}
	}
	%>

	<div
		style="min-height: calc(100vh - 400px); padding: 3rem 2rem; background: linear-gradient(135deg, #ecfdf5 0%, #f0fdfa 100%);">
		<div class="form-container fade-in">
			<h2>Create Your Account</h2>
			<p class="subtitle">Join SilverCare to book compassionate elderly
				care services</p>

			<%
			if (!message.isEmpty()) {
			%>
			<div
				class="alert alert-<%=messageType.equals("success") ? "success" : "error"%>">
				<i
					class="fas fa-<%=messageType.equals("success") ? "check-circle" : "exclamation-circle"%>"></i>
				<%=message%>
			</div>
			<%
			}
			%>
			
			<form method="POST" action="RegisterServlet" name="registerForm"
				onsubmit="return validateRegistrationForm()">
				<div class="form-group">
					<label for="full_name"><i class="fas fa-user"></i> Full
						Name *</label> <input type="text" id="full_name" name="full_name" required
						minlength="2" placeholder="Enter your full name">
				</div>

				<div class="form-group">
					<label for="email"><i class="fas fa-envelope"></i> Email
						Address *</label> <input type="email" id="email" name="email" required
						placeholder="your.email@example.com">
				</div>

				<div class="form-group">
					<label for="password"><i class="fas fa-lock"></i> Password
						*</label> <input type="password" id="password" name="password" required
						minlength="6"
						placeholder="Create a strong password (min 6 characters)">
				</div>

				<div class="form-group">
					<label for="phone"><i class="fas fa-phone"></i> Phone
						Number *</label> <input type="tel" id="phone" name="phone" required
						placeholder="+65 6123 4567" onblur="formatPhoneNumber(this)">
				</div>

				<div class="form-group">
					<label for="address"><i class="fas fa-map-marker-alt"></i>
						Address</label>
					<textarea id="address" name="address" rows="3"
						placeholder="Your address in Singapore"></textarea>
				</div>

				<button type="submit" class="form-submit">
					<i class="fas fa-user-plus"></i> Register Now
				</button>
			</form>
			<%
			if (request.getAttribute("message") != null) {
			%>
			<div
				class="alert alert-<%="success".equals(request.getAttribute("messageType")) ? "success" : "error"%>">
				<%=request.getAttribute("message")%>
			</div>
			<%
			}
			%>
			<div class="form-link">
				Already have an account? <a href="login.jsp">Login here</a>
			</div>
		</div>
	</div>

	<jsp:include page="footer.jsp" />

</body>
</html>