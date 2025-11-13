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
    // Simple in-memory models (front-end / demo only)
    class ServiceCategory {
        String id, name, description, imageUrl;
        ServiceCategory(String id, String name, String description, String imageUrl) {
            this.id = id; this.name = name; this.description = description; this.imageUrl = imageUrl;
        }
    }
    class ServiceItem {
        String id, name, description, price, duration, imageUrl, categoryId;
        ServiceItem(String id, String name, String description,
                    String price, String duration, String imageUrl, String categoryId) {
            this.id = id; this.name = name; this.description = description;
            this.price = price; this.duration = duration; this.imageUrl = imageUrl;
            this.categoryId = categoryId;
        }
    }

    List<ServiceCategory> categories = new ArrayList<ServiceCategory>();
    categories.add(new ServiceCategory("inhome", "In-Home Care",
        "Personalized support in the comfort of home.",
        "https://images.unsplash.com/photo-1576765608535-5f04d1e3f289?w=800&q=80"));
    categories.add(new ServiceCategory("assisted", "Assisted Living",
        "Daily living assistance in supported environments.",
        "https://images.unsplash.com/photo-1581579438747-1dc8d17bbce4?w=800&q=80"));
    categories.add(new ServiceCategory("dementia", "Dementia Care",
        "Specialized care for Alzheimer’s and dementia.",
        "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=800&q=80"));
    categories.add(new ServiceCategory("transport", "Transportation",
        "Safe, reliable transport for appointments & outings.",
        "https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=800&q=80"));

    List<ServiceItem> services = new ArrayList<ServiceItem>();
    services.add(new ServiceItem("1", "Personal Home Care",
        "Assistance with bathing, grooming, hygiene and daily routines.",
        "50", "per hour",
        "https://images.unsplash.com/photo-1576765608535-5f04d1e3f289?w=800&q=80",
        "inhome"));
    services.add(new ServiceItem("2", "Companionship Care",
        "Meaningful conversation, games and emotional support.",
        "40", "per hour",
        "https://images.unsplash.com/photo-1581579438747-1dc8d17bbce4?w=800&q=80",
        "inhome"));
    services.add(new ServiceItem("3", "Meal Preparation",
        "Nutritious meals prepared according to dietary needs.",
        "35", "per session",
        "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=800&q=80",
        "inhome"));
    services.add(new ServiceItem("4", "Assisted Living Support",
        "Daily living assistance in assisted living facilities.",
        "45", "per hour",
        "https://images.unsplash.com/photo-1581579438747-1dc8d17bbce4?w=800&q=80",
        "assisted"));
    services.add(new ServiceItem("5", "Medication Management",
        "Proper medication reminders and monitoring.",
        "38", "per visit",
        "https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=800&q=80",
        "assisted"));
    services.add(new ServiceItem("7", "Memory Care",
        "Structured routines and memory activities for dementia clients.",
        "60", "per hour",
        "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=800&q=80",
        "dementia"));
    services.add(new ServiceItem("8", "Cognitive Stimulation",
        "Activities to maintain and improve cognitive function.",
        "55", "per session",
        "https://images.unsplash.com/photo-1576765608535-5f04d1e3f289?w=800&q=80",
        "dementia"));
    services.add(new ServiceItem("10", "Medical Transport",
        "Assisted transport to hospitals and clinics.",
        "65", "per trip",
        "https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=800&q=80",
        "transport"));
    services.add(new ServiceItem("11", "Errands & Shopping",
        "Assistance with groceries, pharmacy runs and more.",
        "30", "per hour",
        "https://images.unsplash.com/photo-1581579438747-1dc8d17bbce4?w=800&q=80",
        "transport"));

    String search = request.getParameter("search");
    String category = request.getParameter("category");
    if (search == null) search = "";
    if (category == null) category = "";
    String searchLower = search.toLowerCase();
%>

<section class="hero" style="padding:4rem 2rem;">
    <div class="container" style="text-align:center;">
        <h1 style="font-size:3rem;font-weight:800;color:#0f172a;margin-bottom:1rem;">
            Our Care Services
        </h1>
        <p style="font-size:1.2rem;color:#475569;max-width:800px;margin:0 auto;">
            Browse curated elderly care services tailored for safety, comfort and dignity.
        </p>
    </div>
</section>

<section style="background:white;padding:1.5rem 2rem;border-bottom:1px solid #e2e8f0;position:sticky;top:80px;z-index:900;">
    <div class="container">
        <form method="GET" action="services.jsp"
              style="display:flex;gap:1rem;align-items:center;flex-wrap:wrap;">
            <div style="flex:1;min-width:240px;">
                <input type="text" name="search" placeholder="Search services..."
                       value="<%= search %>"
                       style="width:100%;padding:0.85rem 1rem;border:2px solid #e2e8f0;
                              border-radius:12px;font-size:1rem;">
            </div>
            <div>
                <select name="category"
                        style="padding:0.85rem 1rem;border:2px solid #e2e8f0;
                               border-radius:12px;font-size:1rem;min-width:200px;">
                    <option value="">All Categories</option>
                    <% for (ServiceCategory c : categories) { %>
                        <option value="<%= c.id %>"
                            <%= c.id.equals(category) ? "selected" : "" %>>
                            <%= c.name %>
                        </option>
                    <% } %>
                </select>
            </div>
            <button type="submit" class="btn btn-primary">
                <i class="fas fa-search"></i> Search
            </button>
        </form>
    </div>
</section>

<% if (search.isEmpty() && category.isEmpty()) { %>
<section class="section" style="padding-top:3rem;">
    <div class="section-header">
        <h2>Browse by Category</h2>
        <p>Select a category to explore services tailored to your needs.</p>
    </div>

    <div class="services-grid container">
        <% for (ServiceCategory c : categories) { %>
        <div class="service-card" onclick="location.href='services.jsp?category=<%= c.id %>'"
             style="cursor:pointer;">
            <img class="service-image" src="<%= c.imageUrl %>" alt="<%= c.name %>">
            <div class="service-content">
                <span class="service-category"><%= c.name %></span>
                <p><%= c.description %></p>
                <div class="service-meta">
                    <div style="color:#64748b;font-size:0.9rem;">
                        Curated services under this category
                    </div>
                    <div>
                        <i class="fas fa-arrow-right"></i>
                    </div>
                </div>
            </div>
        </div>
        <% } %>
    </div>
</section>
<% } %>

<section class="section" style="padding-top:2rem;">
    <div class="container">
        <div class="card">
            <div class="card-header">
                <h3><i class="fas fa-list"></i>
                    <%= (category.isEmpty() && search.isEmpty()) ? "All Services" : "Filtered Services" %>
                </h3>
                <span style="color:#64748b;">
                    <% 
                        int count = 0;
                        for (ServiceItem s : services) {
                            boolean matchCat = category.isEmpty() || s.categoryId.equals(category);
                            boolean matchSearch = searchLower.isEmpty()
                                || s.name.toLowerCase().contains(searchLower)
                                || s.description.toLowerCase().contains(searchLower);
                            if (matchCat && matchSearch) count++;
                        }
                    %>
                    <%= count %> service(s) found
                </span>
            </div>
            <div class="card-body">
                <% if (count == 0) { %>
                    <div style="text-align:center;padding:3rem 1rem;">
                        <div style="width:90px;height:90px;border-radius:50%;
                                    background:#f1f5f9;margin:0 auto 1rem;
                                    display:flex;align-items:center;justify-content:center;
                                    font-size:2rem;color:#94a3b8;">
                            <i class="fas fa-search"></i>
                        </div>
                        <h3 style="font-size:1.5rem;font-weight:700;color:#0f172a;">
                            No services match your search
                        </h3>
                        <p style="color:#64748b;margin-bottom:1.5rem;">
                            Try a different keyword or view all services.
                        </p>
                        <a href="services.jsp" class="btn btn-primary">
                            Clear Filters
                        </a>
                    </div>
                <% } else { %>
                    <div class="services-grid">
                        <% for (ServiceItem s : services) {
                            boolean matchCat = category.isEmpty() || s.categoryId.equals(category);
                            boolean matchSearch = searchLower.isEmpty()
                                || s.name.toLowerCase().contains(searchLower)
                                || s.description.toLowerCase().contains(searchLower);
                            if (!matchCat || !matchSearch) continue;
                        %>
                        <div class="service-card">
                            <img class="service-image" src="<%= s.imageUrl %>"
                                 alt="<%= s.name %>">
                            <div class="service-content">
                                <span class="service-category">
                                    <% 
                                        for (ServiceCategory c : categories) {
                                            if (c.id.equals(s.categoryId)) { out.print(c.name); break; }
                                        }
                                    %>
                                </span>
                                <h3><%= s.name %></h3>
                                <p><%= s.description %></p>
                                <div class="service-meta">
                                    <div class="service-price">$<%= s.price %></div>
                                    <div class="service-duration"><%= s.duration %></div>
                                </div>
                                <a href="service-details.jsp?id=<%= s.id %>"
                                   class="btn btn-primary" style="width:100%;justify-content:center;margin-top:1rem;">
                                    View Details <i class="fas fa-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                        <% } %>
                    </div>
                <% } %>
            </div>
        </div>
    </div>
</section>

<section class="section" style="background:linear-gradient(135deg,#10b981,#14b8a6);color:white;text-align:center;">
    <div class="container">
        <h2 style="font-size:2rem;font-weight:800;margin-bottom:0.75rem;">
            Need help choosing the right service?
        </h2>
        <p style="font-size:1.05rem;margin-bottom:1.5rem;opacity:0.96;">
            Our care coordinators can guide you based on your loved one's needs.
        </p>
        <a href="register.jsp" class="btn" style="background:white;color:#10b981;">
            <i class="fas fa-user-plus"></i> Talk to Us
        </a>
    </div>
</section>

<jsp:include page="footer.jsp" />

</body>
</html>