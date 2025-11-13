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

<div class="section" style="background:#f8fafc;min-height:calc(100vh - 400px);">
    <div class="form-container">
        <h2>Welcome Back</h2>
        <p class="subtitle">Log in to continue to your SilverCare dashboard</p>

        <!-- Login Form -->
        <form action="login.jsp" method="post" onsubmit="return validateLoginForm()">
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" id="email" placeholder="you@example.com" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" id="password" placeholder="Enter your password" required>
            </div>

            <div class="form-group">
                <label>Login As</label>
                <select name="role" required>
                    <option value="">Select role</option>
                    <option value="admin">Admin</option>
                    <option value="client">Client</option>
                </select>
            </div>

            <button type="submit" class="form-submit">
                <i class="fas fa-sign-in-alt"></i> Login
            </button>

            <div class="form-link">
                Don't have an account? <a href="register.jsp">Register</a>
            </div>
        </form>

        <%
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String role = request.getParameter("role");

            if (email != null && password != null && role != null) {
                // ✅ Simple mock login logic (replace later with DB validation)
                if (("admin@gmail.com".equals(email) && "admin123".equals(password) && "admin".equals(role)) ||
                    ("client@gmail.com".equals(email) && "client123".equals(password) && "client".equals(role))) {

                    session.setAttribute("userEmail", email);
                    session.setAttribute("userRole", role);

                    if ("admin".equals(role)) {
                        response.sendRedirect("admin-dashboard.jsp");
                    } else {
                        response.sendRedirect("client-dashboard.jsp");
                    }
                } else {
        %>
                    <div class="alert alert-error" style="margin-top:1rem;">
                        Invalid login credentials. Please try again.
                    </div>
        <%
                }
            }
        %>
    </div>
</div>

<jsp:include page="footer.jsp" />

</body>
</html>