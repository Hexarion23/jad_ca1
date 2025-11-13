<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="css/styles.css">
<script src="https://kit.fontawesome.com/a2e0f1f1b0.js" crossorigin="anonymous"></script>
<script src="js/scripts.js"></script>
</head>
<body>

<%
    String userRole = (String) session.getAttribute("userRole");
    if (!"admin".equals(userRole)) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    class Service {
        String id, name, category, price, duration, status;
        Service(String id, String name, String category, String price, String duration, String status) {
            this.id = id; this.name = name; this.category = category;
            this.price = price; this.duration = duration; this.status = status;
        }
    }

    List<Service> services = Arrays.asList(
        new Service("1", "In-Home Companion Care", "In-Home Care", "45", "per hour", "Active"),
        new Service("2", "Personal Care Assistance", "In-Home Care", "55", "per hour", "Active"),
        new Service("3", "Memory Care Support", "Dementia Care", "65", "per hour", "Active"),
        new Service("4", "Medication Management", "Assisted Living", "40", "per visit", "Active"),
        new Service("5", "Physical Therapy", "Rehabilitation", "75", "per session", "Inactive")
    );

    String message = "";
    String messageType = "";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            message = "New service added successfully! (Simulated for assignment)";
            messageType = "success";
        } else if ("edit".equals(action)) {
            message = "Service updated successfully! (Simulated)";
            messageType = "success";
        } else if ("delete".equals(action)) {
            message = "Service deleted successfully! (Simulated)";
            messageType = "success";
        }
    }
%>

<div style="min-height:calc(100vh - 400px);padding:3rem 2rem;background:#f8fafc;">
    <div class="container">
        <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:2rem;">
            <div>
                <h1 style="font-size:2.4rem;font-weight:800;color:#0f172a;">
                    <i class="fas fa-cog"></i> Manage Services
                </h1>
                <p style="color:#64748b;font-size:1.05rem;">
                    Create, edit, and manage care services (front-end simulation).
                </p>
            </div>
            <div style="display:flex;gap:1rem;">
                <a href="admin-dashboard.jsp" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </a>
                <button onclick="openAddServiceModal()" class="btn btn-primary">
                    <i class="fas fa-plus"></i> Add New Service
                </button>
            </div>
        </div>

        <% if (!message.isEmpty()) { %>
        <div class="alert alert-success">
            <i class="fas fa-check-circle"></i> <%= message %>
        </div>
        <% } %>

        <div class="card">
            <div class="card-header">
                <h3><i class="fas fa-list"></i> All Services</h3>
                <div style="display:flex;gap:0.75rem;align-items:center;">
                    <input type="text" placeholder="Search services..."
                           style="padding:0.5rem 1rem;border:1px solid #e2e8f0;border-radius:8px;">
                    <select style="padding:0.5rem 1rem;border:1px solid #e2e8f0;border-radius:8px;">
                        <option>All Categories</option>
                        <option>In-Home Care</option>
                        <option>Assisted Living</option>
                        <option>Dementia Care</option>
                        <option>Transportation</option>
                        <option>Rehabilitation</option>
                    </select>
                </div>
            </div>
            <div class="card-body">
                <table>
                    <thead>
                        <tr>
                            <th>Service Name</th>
                            <th>Category</th>
                            <th>Price</th>
                            <th>Duration</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Service s : services) { %>
                        <tr>
                            <td>
                                <div style="font-weight:600;color:#0f172a;"><%= s.name %></div>
                            </td>
                            <td><%= s.category %></td>
                            <td style="font-weight:700;color:#10b981;">$<%= s.price %></td>
                            <td><%= s.duration %></td>
                            <td>
                                <span style="padding:0.25rem 0.75rem;border-radius:20px;font-weight:600;
                                             font-size:0.85rem;
                                    <%= "Active".equals(s.status)
                                         ? "background:#d1fae5;color:#065f46;"
                                         : "background:#fee2e2;color:#991b1b;" %>">
                                    <i class="fas fa-<%= "Active".equals(s.status) ? "check-circle" : "times-circle" %>"></i>
                                    <%= s.status %>
                                </span>
                            </td>
                            <td>
                                <div style="display:flex;gap:0.4rem;">
                                    <button onclick="alert('Edit service: <%= s.name %> (demo only)');"
                                            class="btn-icon" title="Edit">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                    <button onclick="if(confirmDelete('<%= s.name %>')){alert('Deleted (demo only)');}"
                                            class="btn-icon btn-danger" title="Delete">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<div id="addServiceModal"
     style="display:none;position:fixed;inset:0;background:rgba(0,0,0,0.5);
            z-index:1000;padding:2rem;overflow-y:auto;">
    <div style="max-width:640px;margin:2rem auto;background:white;border-radius:20px;padding:2rem;">
        <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:1.5rem;">
            <h2 style="font-size:1.8rem;font-weight:700;color:#0f172a;">
                <i class="fas fa-plus-circle"></i> Add New Service
            </h2>
            <button onclick="closeAddServiceModal()"
                    style="background:none;border:none;font-size:1.4rem;color:#64748b;cursor:pointer;">
                <i class="fas fa-times"></i>
            </button>
        </div>

        <form method="POST" action="manage-services.jsp">
            <input type="hidden" name="action" value="add">
            <div class="form-group">
                <label><i class="fas fa-tag"></i> Service Name *</label>
                <input type="text" name="service_name" required
                       placeholder="e.g., Personal Care Assistance">
            </div>
            <div class="form-group">
                <label><i class="fas fa-th-large"></i> Category *</label>
                <select name="category" required>
                    <option value="">Select a category</option>
                    <option>In-Home Care</option>
                    <option>Assisted Living</option>
                    <option>Dementia Care</option>
                    <option>Transportation</option>
                    <option>Rehabilitation</option>
                </select>
            </div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem;">
                <div class="form-group">
                    <label><i class="fas fa-dollar-sign"></i> Price *</label>
                    <input type="number" name="price" required placeholder="45" step="0.01">
                </div>
                <div class="form-group">
                    <label><i class="fas fa-clock"></i> Duration *</label>
                    <select name="duration" required>
                        <option>per hour</option>
                        <option>per visit</option>
                        <option>per session</option>
                        <option>per day</option>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <label><i class="fas fa-align-left"></i> Description</label>
                <textarea name="description" rows="4"
                          placeholder="Describe the service... (for demo only)"></textarea>
            </div>
            <div class="form-group">
                <label><i class="fas fa-image"></i> Image URL</label>
                <input type="url" name="image_url" placeholder="https://example.com/image.jpg">
            </div>
            <button type="submit" class="btn btn-primary"
                    style="width:100%;justify-content:center;padding:1rem;font-size:1.05rem;">
                <i class="fas fa-check"></i> Create Service (Demo)
            </button>
        </form>
    </div>
</div>

<style>
.btn-icon {
    background:white;
    border:1px solid #e2e8f0;
    padding:0.4rem 0.5rem;
    border-radius:8px;
    cursor:pointer;
    transition:all 0.2s ease;
    color:#64748b;
}
.btn-icon:hover {
    border-color:#10b981;
    color:#10b981;
    background:#ecfdf5;
}
.btn-icon.btn-danger:hover {
    border-color:#ef4444;
    color:#ef4444;
    background:#fee2e2;
}
</style>

<script>
function openAddServiceModal() {
    document.getElementById('addServiceModal').style.display = 'block';
}
function closeAddServiceModal() {
    document.getElementById('addServiceModal').style.display = 'none';
}
</script>

<jsp:include page="footer.jsp" />

</body>
</html>