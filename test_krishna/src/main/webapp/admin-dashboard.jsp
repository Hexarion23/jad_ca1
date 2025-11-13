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

    int totalClients = 25;
    int totalServices = 12;
    int pendingBookings = 8;
    int completedBookings = 42;
    double monthlyRevenue = 15250.00;
%>

<div style="min-height:calc(100vh - 400px);padding:3rem 2rem;background:#f8fafc;">
    <div class="container">
        <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:2rem;">
            <div>
                <h1 style="font-size:2.5rem;font-weight:800;color:#0f172a;">
                    <i class="fas fa-shield-alt"></i> Admin Dashboard
                </h1>
                <p style="color:#64748b;font-size:1.05rem;">Welcome back, Administrator</p>
            </div>
            <div style="display:flex;gap:1rem;">
                <a href="manage-services.jsp" class="btn btn-primary">
                    <i class="fas fa-cog"></i> Manage Services
                </a>
                <a href="view-clients.jsp" class="btn btn-secondary">
                    <i class="fas fa-users"></i> View Clients
                </a>
            </div>
        </div>

        <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));
                    gap:1.5rem;margin-bottom:3rem;">
            <div class="stats-card" style="background:linear-gradient(135deg,#10b981,#059669);">
                <div style="display:flex;justify-content:space-between;align-items:flex-start;">
                    <div>
                        <p style="color:rgba(255,255,255,0.9);font-size:0.85rem;margin-bottom:0.3rem;">
                            Total Clients
                        </p>
                        <h2 style="color:white;font-size:2.3rem;font-weight:800;margin:0;">
                            <%= totalClients %>
                        </h2>
                    </div>
                    <div style="width:52px;height:52px;background:rgba(255,255,255,0.2);
                                border-radius:14px;display:flex;align-items:center;
                                justify-content:center;">
                        <i class="fas fa-users" style="color:white;font-size:1.5rem;"></i>
                    </div>
                </div>
                <p style="color:rgba(255,255,255,0.8);font-size:0.8rem;margin-top:0.75rem;">
                    <i class="fas fa-arrow-up"></i> +12% from last month
                </p>
            </div>

            <div class="stats-card" style="background:linear-gradient(135deg,#3b82f6,#2563eb);">
                <div style="display:flex;justify-content:space-between;align-items:flex-start;">
                    <div>
                        <p style="color:rgba(255,255,255,0.9);font-size:0.85rem;margin-bottom:0.3rem;">
                            Total Services
                        </p>
                        <h2 style="color:white;font-size:2.3rem;font-weight:800;margin:0;">
                            <%= totalServices %>
                        </h2>
                    </div>
                    <div style="width:52px;height:52px;background:rgba(255,255,255,0.2);
                                border-radius:14px;display:flex;align-items:center;
                                justify-content:center;">
                        <i class="fas fa-th-large" style="color:white;font-size:1.5rem;"></i>
                    </div>
                </div>
                <p style="color:rgba(255,255,255,0.8);font-size:0.8rem;margin-top:0.75rem;">
                    <i class="fas fa-check"></i> 8 active categories
                </p>
            </div>

            <div class="stats-card" style="background:linear-gradient(135deg,#f59e0b,#d97706);">
                <div style="display:flex;justify-content:space-between;align-items:flex-start;">
                    <div>
                        <p style="color:rgba(255,255,255,0.9);font-size:0.85rem;margin-bottom:0.3rem;">
                            Pending Bookings
                        </p>
                        <h2 style="color:white;font-size:2.3rem;font-weight:800;margin:0;">
                            <%= pendingBookings %>
                        </h2>
                    </div>
                    <div style="width:52px;height:52px;background:rgba(255,255,255,0.2);
                                border-radius:14px;display:flex;align-items:center;
                                justify-content:center;">
                        <i class="fas fa-clock" style="color:white;font-size:1.5rem;"></i>
                    </div>
                </div>
                <p style="color:rgba(255,255,255,0.8);font-size:0.8rem;margin-top:0.75rem;">
                    <i class="fas fa-exclamation-circle"></i> Requires attention
                </p>
            </div>

            <div class="stats-card" style="background:linear-gradient(135deg,#8b5cf6,#7c3aed);">
                <div style="display:flex;justify-content:space-between;align-items:flex-start;">
                    <div>
                        <p style="color:rgba(255,255,255,0.9);font-size:0.85rem;margin-bottom:0.3rem;">
                            Monthly Revenue
                        </p>
                        <h2 style="color:white;font-size:2.3rem;font-weight:800;margin:0;">
                            $<%= String.format("%.0f", monthlyRevenue) %>
                        </h2>
                    </div>
                    <div style="width:52px;height:52px;background:rgba(255,255,255,0.2);
                                border-radius:14px;display:flex;align-items:center;
                                justify-content:center;">
                        <i class="fas fa-dollar-sign" style="color:white;font-size:1.5rem;"></i>
                    </div>
                </div>
                <p style="color:rgba(255,255,255,0.8);font-size:0.8rem;margin-top:0.75rem;">
                    <i class="fas fa-arrow-up"></i> +18% from last month
                </p>
            </div>
        </div>

        <div class="card">
            <div class="card-header">
                <h3><i class="fas fa-bolt"></i> Quick Actions</h3>
            </div>
            <div class="card-body" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(230px,1fr));
                                         gap:1.5rem;">
                <a href="manage-services.jsp" class="action-card">
                    <div class="action-icon"
                         style="background:linear-gradient(135deg,#10b981,#059669);">
                        <i class="fas fa-plus"></i>
                    </div>
                    <h4>Add New Service</h4>
                    <p>Create and configure a new care service.</p>
                </a>
                <a href="view-clients.jsp" class="action-card">
                    <div class="action-icon"
                         style="background:linear-gradient(135deg,#3b82f6,#2563eb);">
                        <i class="fas fa-users"></i>
                    </div>
                    <h4>View All Clients</h4>
                    <p>Manage client accounts and information.</p>
                </a>
                <div class="action-card" style="cursor:not-allowed;opacity:0.6;">
                    <div class="action-icon"
                         style="background:linear-gradient(135deg,#f59e0b,#d97706);">
                        <i class="fas fa-calendar-check"></i>
                    </div>
                    <h4>Manage Bookings</h4>
                    <p>Review and process pending bookings.</p>
                </div>
                <div class="action-card" style="cursor:not-allowed;opacity:0.6;">
                    <div class="action-icon"
                         style="background:linear-gradient(135deg,#8b5cf6,#7c3aed);">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h4>View Reports</h4>
                    <p>Access analytics and performance reports.</p>
                </div>
            </div>
        </div>

        <div class="card" style="margin-top:2rem;">
            <div class="card-header">
                <h3><i class="fas fa-history"></i> Recent Activity</h3>
            </div>
            <div class="card-body">
                <div class="activity-item">
                    <div class="activity-icon" style="background:#d1fae5;color:#059669;">
                        <i class="fas fa-user-plus"></i>
                    </div>
                    <div>
                        <h4>New Client Registration</h4>
                        <p>Mrs. Chen registered for home care services.</p>
                        <span class="activity-time">2 hours ago</span>
                    </div>
                </div>
                <div class="activity-item">
                    <div class="activity-icon" style="background:#dbeafe;color:#2563eb;">
                        <i class="fas fa-calendar-check"></i>
                    </div>
                    <div>
                        <h4>Booking Completed</h4>
                        <p>Dementia Care service for Mr. Tan completed successfully.</p>
                        <span class="activity-time">5 hours ago</span>
                    </div>
                </div>
                <div class="activity-item">
                    <div class="activity-icon" style="background:#fef3c7;color:#d97706;">
                        <i class="fas fa-edit"></i>
                    </div>
                    <div>
                        <h4>Service Updated</h4>
                        <p>"In-Home Companion Care" pricing updated.</p>
                        <span class="activity-time">1 day ago</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />

<style>
.stats-card {
    padding: 1.8rem;
    border-radius: 20px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.1);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}
.stats-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 40px rgba(0,0,0,0.18);
}
.action-card {
    display:block;
    padding:1.6rem;
    background:white;
    border-radius:16px;
    border:1px solid #e2e8f0;
    text-decoration:none;
    transition:all 0.3s ease;
}
.action-card:hover {
    border-color:#10b981;
    box-shadow:0 10px 30px rgba(16,185,129,0.22);
    transform:translateY(-4px);
}
.action-icon {
    width:52px;
    height:52px;
    border-radius:14px;
    display:flex;
    align-items:center;
    justify-content:center;
    color:white;
    margin-bottom:0.75rem;
    font-size:1.4rem;
}
.activity-item {
    display:flex;
    gap:1rem;
    padding:1.25rem 0;
    border-bottom:1px solid #e2e8f0;
}
.activity-item:last-child { border-bottom:none; }
.activity-icon {
    width:44px;
    height:44px;
    border-radius:12px;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:1.2rem;
}
.activity-time {
    font-size:0.75rem;
    color:#94a3b8;
}
</style>


</body>
</html>