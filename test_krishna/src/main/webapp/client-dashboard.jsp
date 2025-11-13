<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<jsp:include page="header.jsp" />

<%
    String userName = (String) session.getAttribute("userName");
    String userEmail = (String) session.getAttribute("userEmail");
    if (userName == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    java.util.Map<String, java.util.Map<String, String>> allUsers =
        (java.util.Map<String, java.util.Map<String, String>>) application.getAttribute("allUsers");

    Map<String,String> userData = null;
    if (allUsers != null && userEmail != null && allUsers.containsKey(userEmail)) {
        userData = allUsers.get(userEmail);
    }

    List<Map<String,Object>> bookings =
        (List<Map<String,Object>>) session.getAttribute("bookings");
    if (bookings == null) bookings = new ArrayList<Map<String,Object>>();

    String message = "";
    String messageType = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String fullName = request.getParameter("full_name");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        if (userData != null) {
            userData.put("fullName", fullName);
            userData.put("phone", phone);
            userData.put("address", address);
            session.setAttribute("userName", fullName);
            message = "Profile updated successfully!";
            messageType = "success";
        }
    }
%>

<div style="min-height:calc(100vh - 400px);padding:3rem 2rem;background:#f8fafc;">
    <div class="container">
        <h1 style="font-size:2.5rem;font-weight:800;color:#0f172a;margin-bottom:2rem;">
            <i class="fas fa-user-circle"></i> My Dashboard
        </h1>

        <% if (!message.isEmpty()) { %>
        <div class="alert alert-success">
            <i class="fas fa-check-circle"></i> <%= message %>
        </div>
        <% } %>

        <div style="display:grid;grid-template-columns:1fr 2fr;gap:2rem;">
            <div>
                <div class="card">
                    <div class="card-body">
                        <div style="text-align:center;margin-bottom:2rem;">
                            <div style="width:100px;height:100px;
                                        background:linear-gradient(135deg,#10b981,#14b8a6);
                                        border-radius:50%;display:flex;align-items:center;
                                        justify-content:center;margin:0 auto 1rem;
                                        box-shadow:0 10px 30px rgba(16,185,129,0.3);">
                                <span style="font-size:3rem;color:white;font-weight:700;">
                                    <%= userName.substring(0,1).toUpperCase() %>
                                </span>
                            </div>
                            <h2 style="font-size:1.5rem;font-weight:700;color:#0f172a;">
                                <%= userName %>
                            </h2>
                            <p style="color:#64748b;"><%= userEmail %></p>
                        </div>

                        <% if (userData != null) { %>
                        <form method="POST" action="client-dashboard.jsp">
                            <div class="form-group">
                                <label><i class="fas fa-user"></i> Full Name</label>
                                <input type="text" name="full_name"
                                       value="<%= userData.get("fullName") %>" required>
                            </div>
                            <div class="form-group">
                                <label><i class="fas fa-phone"></i> Phone</label>
                                <input type="tel" name="phone"
                                       value="<%= userData.get("phone") != null ? userData.get("phone") : "" %>">
                            </div>
                            <div class="form-group">
                                <label><i class="fas fa-map-marker-alt"></i> Address</label>
                                <textarea name="address" rows="3"><%= userData.get("address") != null ? userData.get("address") : "" %></textarea>
                            </div>
                            <button type="submit" class="btn btn-primary"
                                    style="width:100%;justify-content:center;">
                                <i class="fas fa-save"></i> Update Profile
                            </button>
                        </form>
                        <% } %>
                    </div>
                </div>

                <div class="card" style="margin-top:1rem;background:#ecfdf5;border:1px solid #10b981;">
                    <div class="card-body">
                        <h3 style="font-weight:700;color:#059669;margin-bottom:1rem;">
                            <i class="fas fa-info-circle"></i> Quick Stats
                        </h3>
                        <div style="display:flex;flex-direction:column;gap:0.5rem;font-size:0.95rem;">
                            <div style="display:flex;justify-content:space-between;">
                                <span style="color:#065f46;">Total Bookings:</span>
                                <span style="font-weight:700;color:#059669;"><%= bookings.size() %></span>
                            </div>
                            <div style="display:flex;justify-content:space-between;">
                                <span style="color:#065f46;">Member Since:</span>
                                <span style="font-weight:700;color:#059669;">2025</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <div class="card">
                    <div class="card-header">
                        <h3><i class="fas fa-calendar-check"></i> My Bookings</h3>
                    </div>
                    <div class="card-body">
                        <% if (bookings.isEmpty()) { %>
                        <div style="text-align:center;padding:3rem 1rem;">
                            <div style="width:80px;height:80px;background:#f1f5f9;border-radius:50%;
                                        display:flex;align-items:center;justify-content:center;
                                        margin:0 auto 1rem;font-size:2.2rem;color:#94a3b8;">
                                <i class="fas fa-calendar"></i>
                            </div>
                            <h3 style="font-weight:700;color:#0f172a;margin-bottom:0.5rem;">No bookings yet</h3>
                            <p style="color:#64748b;margin-bottom:1.5rem;">
                                Start booking services to see them here.
                            </p>
                            <a href="services.jsp" class="btn btn-primary">
                                <i class="fas fa-search"></i> Browse Services
                            </a>
                        </div>
                        <% } else { %>
                        <table>
                            <thead>
                                <tr>
                                    <th>Booking Date</th>
                                    <th>Services</th>
                                    <th>Total Amount</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (int i = bookings.size() - 1; i >= 0; i--) {
                                    Map<String,Object> booking = bookings.get(i);
                                    List<Map<String,String>> items =
                                        (List<Map<String,String>>) booking.get("items");
                                %>
                                <tr>
                                    <td><%= booking.get("bookingDate") %></td>
                                    <td>
                                        <% for (Map<String,String> item : items) { %>
                                        <div style="margin-bottom:0.25rem;">
                                            <%= item.get("serviceName") %> (x<%= item.get("quantity") %>)
                                        </div>
                                        <% } %>
                                    </td>
                                    <td style="font-weight:700;color:#10b981;">
                                        $<%= String.format("%.2f", ((Double) booking.get("total")) * 1.08) %>
                                    </td>
                                    <td>
                                        <span style="background:#d1fae5;color:#065f46;
                                                     padding:0.25rem 0.75rem;border-radius:20px;
                                                     font-weight:600;font-size:0.85rem;">
                                            <i class="fas fa-check-circle"></i>
                                            <%= booking.get("status") %>
                                        </span>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />

</body>
</html>