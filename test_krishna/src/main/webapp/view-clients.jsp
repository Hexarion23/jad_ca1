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
    String userRole = (String) session.getAttribute("userRole");
    if (!"admin".equals(userRole)) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    class Client {
        String name, email, phone, registrationDate, bookingCount, status;
        Client(String name, String email, String phone, String registrationDate,
               String bookingCount, String status) {
            this.name = name; this.email = email; this.phone = phone;
            this.registrationDate = registrationDate; this.bookingCount = bookingCount;
            this.status = status;
        }
    }

    java.util.Map<String, java.util.Map<String, String>> allUsers =
        (java.util.Map<String, java.util.Map<String, String>>) application.getAttribute("allUsers");

    List<Client> clients = new ArrayList<Client>();
    if (allUsers != null) {
        for (java.util.Map<String,String> user : allUsers.values()) {
            if ("client".equals(user.get("role"))) {
                clients.add(new Client(
                    user.get("fullName"),
                    user.get("email"),
                    user.get("phone") != null ? user.get("phone") : "N/A",
                    "2025-01-01",
                    "0",
                    "Active"
                ));
            }
        }
    }

    if (clients.isEmpty()) {
        clients = Arrays.asList(
            new Client("Mrs. Tan", "tan@example.com", "+65 9123 4567", "2025-01-15", "3", "Active"),
            new Client("Mr. Lim", "lim@example.com", "+65 9234 5678", "2025-01-10", "5", "Active"),
            new Client("Mrs. Chen", "chen@example.com", "+65 9345 6789", "2025-01-20", "2", "Active")
        );
    }
%>

<div style="min-height:calc(100vh - 400px);padding:3rem 2rem;background:#f8fafc;">
    <div class="container">
        <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:2rem;">
            <div>
                <h1 style="font-size:2.4rem;font-weight:800;color:#0f172a;">
                    <i class="fas fa-users"></i> Registered Clients
                </h1>
                <p style="color:#64748b;font-size:1.05rem;">
                    <%= clients.size() %> total clients registered (demo view)
                </p>
            </div>
            <a href="admin-dashboard.jsp" class="btn btn-secondary">
                <i class="fas fa-arrow-left"></i> Back to Dashboard
            </a>
        </div>

        <div class="card">
            <div class="card-header">
                <h3><i class="fas fa-list"></i> All Clients</h3>
                <input type="text" placeholder="Search clients..."
                       style="padding:0.5rem 1rem;border:1px solid #e2e8f0;border-radius:8px;">
            </div>
            <div class="card-body">
                <% if (clients.isEmpty()) { %>
                <div style="padding:3rem 1rem;text-align:center;">
                    <div style="width:80px;height:80px;background:#f1f5f9;border-radius:50%;
                                display:flex;align-items:center;justify-content:center;
                                margin:0 auto 1rem;font-size:2.2rem;color:#94a3b8;">
                        <i class="fas fa-users"></i>
                    </div>
                    <h3 style="font-weight:700;color:#0f172a;margin-bottom:0.5rem;">
                        No clients registered yet
                    </h3>
                    <p style="color:#64748b;">
                        Clients will appear here once they register on the platform.
                    </p>
                </div>
                <% } else { %>
                <table>
                    <thead>
                        <tr>
                            <th>Client Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Registration Date</th>
                            <th>Total Bookings</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Client c : clients) { %>
                        <tr>
                            <td>
                                <div style="display:flex;align-items:center;gap:0.75rem;">
                                    <div style="width:40px;height:40px;
                                                background:linear-gradient(135deg,#10b981,#14b8a6);
                                                border-radius:50%;display:flex;align-items:center;
                                                justify-content:center;color:white;font-weight:700;">
                                        <%= c.name.substring(0,1) %>
                                    </div>
                                    <div style="font-weight:600;color:#0f172a;"><%= c.name %></div>
                                </div>
                            </td>
                            <td><%= c.email %></td>
                            <td><%= c.phone %></td>
                            <td><%= c.registrationDate %></td>
                            <td style="text-align:center;font-weight:700;color:#10b981;">
                                <%= c.bookingCount %>
                            </td>
                            <td>
                                <span style="padding:0.25rem 0.75rem;border-radius:20px;
                                             font-weight:600;font-size:0.85rem;
                                             background:#d1fae5;color:#065f46;">
                                    <i class="fas fa-check-circle"></i> <%= c.status %>
                                </span>
                            </td>
                            <td>
                                <div style="display:flex;gap:0.4rem;">
                                    <button onclick="alert('View details for: <%= c.name %> (demo only)');"
                                            class="btn-icon" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button onclick="copyToClipboard('<%= c.email %>');"
                                            class="btn-icon" title="Copy Email">
                                        <i class="fas fa-envelope"></i>
                                    </button>
                                </div>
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

<jsp:include page="footer.jsp" />

</body>
</html>