<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String currentPage = request.getRequestURI();
    String userName = (String) session.getAttribute("userName");
    String userRole = (String) session.getAttribute("userRole");
    java.util.List<java.util.Map<String, String>> cart = 
        (java.util.List<java.util.Map<String, String>>) session.getAttribute("cart");
    int cartCount = (cart != null) ? cart.size() : 0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SilverCare</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="${pageContext.request.contextPath}/js/scripts.js" defer></script>
</head>
<body>
<header class="header">
    <div class="header-container fade-in">
        <a href="index.jsp" class="logo">
            <div class="logo-icon">
                <i class="fas fa-heart"></i>
            </div>
            <div class="logo-text">
                <h1>SilverCare</h1>
                <p>Compassionate Elderly Care</p>
            </div>
        </a>

        <nav>
            <ul class="nav-menu">
                <li>
                    <a href="index.jsp"
                       class="<%= currentPage.contains("index.jsp") ? "active" : "" %>">
                        <i class="fas fa-home"></i> Home
                    </a>
                </li>
                <li>
                    <a href="services.jsp"
                       class="<%= currentPage.contains("services.jsp") ? "active" : "" %>">
                        <i class="fas fa-th-large"></i> Services
                    </a>
                </li>

                <% if ("admin".equals(userRole)) { %>
                    <li>
                        <a href="admin-dashboard.jsp"
                           class="<%= currentPage.contains("admin-dashboard.jsp") ? "active" : "" %>">
                            <i class="fas fa-shield-alt"></i> Admin Dashboard
                        </a>
                    </li>
                    <li>
                        <a href="manage-services.jsp"
                           class="<%= currentPage.contains("manage-services.jsp") ? "active" : "" %>">
                            <i class="fas fa-cog"></i> Manage Services
                        </a>
                    </li>
                <% } else if (userName != null) { %>
                    <li>
                        <a href="cart.jsp"
                           class="<%= currentPage.contains("cart.jsp") ? "active" : "" %>">
                            <i class="fas fa-shopping-cart"></i> My Cart
                            <% if (cartCount > 0) { %>
                                <span class="cart-badge"><%= cartCount %></span>
                            <% } %>
                        </a>
                    </li>
                    <li>
                        <a href="client-dashboard.jsp"
                           class="<%= currentPage.contains("client-dashboard.jsp") ? "active" : "" %>">
                            <i class="fas fa-user"></i> My Profile
                        </a>
                    </li>
                <% } %>

                <% if (userName != null) { %>
                    <li>
                        <a href="logout.jsp" class="btn btn-secondary">
                            <i class="fas fa-sign-out-alt"></i> Logout (<%= userName %>)
                        </a>
                    </li>
                <% } else { %>
                    <li>
                        <a href="login.jsp">
                            <i class="fas fa-sign-in-alt"></i> Login
                        </a>
                    </li>
                    <li>
                        <a href="register.jsp" class="btn btn-primary">
                            <i class="fas fa-user-plus"></i> Register
                        </a>
                    </li>
                <% } %>
            </ul>
        </nav>
    </div>
</header>

<div id="back-to-top" onclick="scrollToTop()">
    <i class="fas fa-arrow-up"></i>
</div>

</body>
</html>