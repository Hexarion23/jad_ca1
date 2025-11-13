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
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if ("admin@silvercare.sg".equals(email) && "admin123".equals(password)) {
            session.setAttribute("userName", "Administrator");
            session.setAttribute("userEmail", email);
            session.setAttribute("userRole", "admin");
            response.sendRedirect("admin-dashboard.jsp");
            return;
        } else {
            message = "Invalid admin credentials. Please try again.";
            messageType = "error";
        }
    }
%>

<div style="min-height:calc(100vh - 400px);padding:3rem 2rem;
            background:linear-gradient(135deg,#0f172a 0%,#1e293b 100%);">
    <div class="form-container fade-in">
        <div style="text-align:center;margin-bottom:2rem;">
            <div style="width:80px;height:80px;
                        background:linear-gradient(135deg,#ef4444 0%,#dc2626 100%);
                        border-radius:50%;display:flex;align-items:center;justify-content:center;
                        margin:0 auto 1rem;box-shadow:0 10px 30px rgba(239,68,68,0.3);">
                <i class="fas fa-shield-alt" style="font-size:2rem;color:white;"></i>
            </div>
        </div>

        <h2>Admin Access</h2>
        <p class="subtitle">Authorized personnel only</p>

        <% if (!message.isEmpty()) { %>
        <div class="alert alert-error">
            <i class="fas fa-exclamation-circle"></i> <%= message %>
        </div>
        <% } %>

        <div style="background:#ecfdf5;border:2px solid #10b981;padding:1rem;
                    border-radius:10px;margin-bottom:1.5rem;font-size:0.85rem;color:#065f46;">
            <i class="fas fa-info-circle"></i>
            <strong> Demo Admin Credentials:</strong><br>
            Email: admin@silvercare.sg<br>
            Password: admin123
        </div>

        <form method="POST" action="admin-login.jsp">
            <div class="form-group">
                <label for="email"><i class="fas fa-envelope"></i> Admin Email</label>
                <input type="email" id="email" name="email" required
                       placeholder="admin@silvercare.sg">
            </div>
            <div class="form-group">
                <label for="password"><i class="fas fa-lock"></i> Admin Password</label>
                <input type="password" id="password" name="password" required
                       placeholder="Enter admin password">
            </div>
            <button type="submit" class="form-submit"
                    style="background:linear-gradient(135deg,#ef4444 0%,#dc2626 100%);">
                <i class="fas fa-sign-in-alt"></i> Admin Login
            </button>
        </form>

        <div class="form-link">
            <a href="login.jsp" style="color:#64748b;">
                <i class="fas fa-arrow-left"></i> Back to Client Login
            </a>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />


</body>
</html>