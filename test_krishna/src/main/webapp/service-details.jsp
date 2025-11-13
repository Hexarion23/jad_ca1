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
    String serviceId = request.getParameter("id");
    if (serviceId == null || serviceId.isEmpty()) {
        response.sendRedirect("services.jsp");
        return;
    }

    class ServiceDetail {
        String id, name, description, price, duration, imageUrl, category, qualifications;
        ServiceDetail(String id, String name, String description,
                      String price, String duration, String imageUrl,
                      String category, String qualifications) {
            this.id = id; this.name = name; this.description = description;
            this.price = price; this.duration = duration; this.imageUrl = imageUrl;
            this.category = category; this.qualifications = qualifications;
        }
    }

    ServiceDetail[] all = {
        new ServiceDetail("1", "Personal Home Care",
            "Comprehensive assistance with daily personal care activities including bathing, dressing, grooming, and personal hygiene. Our caregivers provide compassionate support while maintaining dignity and independence.",
            "50", "per hour",
            "https://images.unsplash.com/photo-1576765608535-5f04d1e3f289?w=800&q=80",
            "In-Home Care",
            "Certified Nursing Assistants with 5+ years of experience."),
        new ServiceDetail("2", "Companionship Care",
            "Meaningful social interaction, conversation, and emotional support to combat loneliness and isolation.",
            "40", "per hour",
            "https://images.unsplash.com/photo-1581579438747-1dc8d17bbce4?w=800&q=80",
            "In-Home Care",
            "Trained companions with elderly care certification."),
        new ServiceDetail("3", "Meal Preparation",
            "Professional meal planning and preparation according to dietary needs, preferences, and restrictions.",
            "35", "per session",
            "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=800&q=80",
            "In-Home Care",
            "Certified nutritionists and trained cooks."),
        new ServiceDetail("4", "Assisted Living Support",
            "Comprehensive daily living assistance in assisted living facilities.",
            "45", "per hour",
            "https://images.unsplash.com/photo-1581579438747-1dc8d17bbce4?w=800&q=80",
            "Assisted Living",
            "Licensed caregivers with assisted living certification."),
        new ServiceDetail("5", "Medication Management",
            "Ensuring proper medication schedule, administration, and monitoring.",
            "38", "per visit",
            "https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=800&q=80",
            "Assisted Living",
            "Registered nurses and certified medication aides."),
        new ServiceDetail("7", "Memory Care",
            "Specialized care for Alzheimer's and dementia patients with structured routines, memory-enhancing activities, and compassionate support.",
            "60", "per hour",
            "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=800&q=80",
            "Dementia Care",
            "Dementia care specialists with advanced certification."),
        new ServiceDetail("8", "Cognitive Stimulation",
            "Engaging activities and exercises designed to maintain and improve cognitive function.",
            "55", "per session",
            "https://images.unsplash.com/photo-1576765608535-5f04d1e3f289?w=800&q=80",
            "Dementia Care",
            "Occupational therapists and cognitive specialists."),
        new ServiceDetail("10", "Medical Transport",
            "Safe, reliable transportation to medical appointments, hospitals, and healthcare facilities.",
            "65", "per trip",
            "https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=800&q=80",
            "Transportation",
            "Licensed drivers with medical transport certification."),
        new ServiceDetail("11", "Errands & Shopping",
            "Assistance with grocery shopping, pharmacy pickups, and essential errands.",
            "30", "per hour",
            "https://images.unsplash.com/photo-1581579438747-1dc8d17bbce4?w=800&q=80",
            "Transportation",
            "Trained assistants and reliable companions.")
    };

    ServiceDetail current = null;
    for (ServiceDetail s : all) {
        if (s.id.equals(serviceId)) { current = s; break; }
    }

    if (current == null) {
        response.sendRedirect("services.jsp");
        return;
    }

    String message = "";
    String messageType = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String userName = (String) session.getAttribute("userName");
        if (userName == null) {
            message = "Please login to add services to your cart.";
            messageType = "error";
        } else {
            String quantity = request.getParameter("quantity");
            String preferredDate = request.getParameter("preferred_date");
            String preferredTime = request.getParameter("preferred_time");
            String notes = request.getParameter("notes");

            java.util.List<java.util.Map<String,String>> cart =
                (java.util.List<java.util.Map<String,String>>) session.getAttribute("cart");
            if (cart == null) { cart = new java.util.ArrayList<java.util.Map<String,String>>(); }

            java.util.Map<String,String> item = new java.util.HashMap<String,String>();
            item.put("serviceId", current.id);
            item.put("serviceName", current.name);
            item.put("price", current.price);
            item.put("duration", current.duration);
            item.put("imageUrl", current.imageUrl);
            item.put("quantity", quantity);
            item.put("preferredDate", preferredDate);
            item.put("preferredTime", preferredTime);
            item.put("notes", notes);

            cart.add(item);
            session.setAttribute("cart", cart);

            message = "Service added to cart successfully!";
            messageType = "success";
            response.setHeader("Refresh", "2;URL=cart.jsp");
        }
    }
%>

<div style="background:#f8fafc;border-bottom:1px solid #e2e8f0;">
    <div class="container" style="padding:1rem 0;">
        <div style="display:flex;align-items:center;gap:0.5rem;color:#64748b;font-size:0.9rem;">
            <a href="index.jsp" style="color:#64748b;text-decoration:none;">Home</a>
            <span>/</span>
            <a href="services.jsp" style="color:#64748b;text-decoration:none;">Services</a>
            <span>/</span>
            <span style="color:#0f172a;font-weight:600;"><%= current.name %></span>
        </div>
    </div>
</div>

<section class="section" style="padding-top:3rem;">
    <div class="container">
        <a href="services.jsp" class="btn btn-secondary" style="margin-bottom:2rem;">
            <i class="fas fa-arrow-left"></i> Back to Services
        </a>

        <% if (!message.isEmpty()) { %>
            <div class="alert alert-<%= messageType %>">
                <i class="fas fa-<%= "success".equals(messageType) ? "check-circle" : "exclamation-circle" %>"></i>
                <%= message %>
            </div>
        <% } %>

        <div style="display:grid;grid-template-columns:1.1fr 1fr;gap:3rem;align-items:flex-start;">
            <div>
                <div style="position:relative;border-radius:25px;overflow:hidden;
                            box-shadow:0 20px 60px rgba(0,0,0,0.15);">
                    <img src="<%= current.imageUrl %>" alt="<%= current.name %>"
                         style="width:100%;height:480px;object-fit:cover;">
                    <div style="position:absolute;top:1.25rem;left:1.25rem;">
                        <span class="service-category" style="background:white;">
                            <%= current.category %>
                        </span>
                    </div>
                </div>

                <div class="card" style="margin-top:2rem;background:#ecfdf5;border:1px solid #bbf7d0;">
                    <div class="card-body" style="display:flex;gap:1rem;align-items:flex-start;">
                        <div style="width:48px;height:48px;border-radius:14px;
                                    background:#10b981;display:flex;align-items:center;
                                    justify-content:center;color:white;font-size:1.5rem;">
                            <i class="fas fa-award"></i>
                        </div>
                        <div>
                            <h3 style="font-weight:700;color:#0f172a;margin-bottom:0.25rem;">
                                Caregiver Qualifications
                            </h3>
                            <p style="color:#065f46;"><%= current.qualifications %></p>
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <h1 style="font-size:2.4rem;font-weight:800;color:#0f172a;margin-bottom:0.5rem;">
                    <%= current.name %>
                </h1>
                <div style="display:flex;align-items:center;gap:1.5rem;margin-bottom:1.5rem;">
                    <div style="display:flex;align-items:center;gap:0.4rem;
                                font-size:2rem;font-weight:800;color:#10b981;">
                        <i class="fas fa-dollar-sign" style="font-size:1.2rem;"></i>
                        <%= current.price %>
                    </div>
                    <div style="display:flex;align-items:center;gap:0.4rem;color:#64748b;">
                        <i class="fas fa-clock"></i>
                        <%= current.duration %>
                    </div>
                </div>

                <p style="color:#475569;font-size:1.05rem;line-height:1.8;margin-bottom:1.75rem;">
                    <%= current.description %>
                </p>

                <div style="margin-bottom:1.75rem;">
                    <h3 style="font-weight:700;color:#0f172a;margin-bottom:0.75rem;">
                        What's Included
                    </h3>
                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:0.5rem;">
                        <div><i class="fas fa-check-circle" style="color:#10b981;"></i>
                            <span style="color:#475569;">Professional caregivers</span></div>
                        <div><i class="fas fa-check-circle" style="color:#10b981;"></i>
                            <span style="color:#475569;">Flexible scheduling</span></div>
                        <div><i class="fas fa-check-circle" style="color:#10b981;"></i>
                            <span style="color:#475569;">Personalized care plans</span></div>
                        <div><i class="fas fa-check-circle" style="color:#10b981;"></i>
                            <span style="color:#475569;">Regular family updates</span></div>
                    </div>
                </div>

                <div class="card">
                    <div class="card-body">
                        <h3 style="font-size:1.4rem;font-weight:800;color:#0f172a;margin-bottom:1.25rem;">
                            <i class="fas fa-calendar-plus"></i> Book This Service
                        </h3>
                        <form method="POST" action="service-details.jsp?id=<%= serviceId %>">
                            <div class="form-group">
                                <label>Number of <%= current.duration.contains("hour") ? "Hours" : "Sessions" %></label>
                                <input type="number" name="quantity" min="1" value="1" required>
                            </div>

                            <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem;">
                                <div class="form-group">
                                    <label><i class="fas fa-calendar"></i> Preferred Date</label>
                                    <input type="date" name="preferred_date" required
                                           min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
                                </div>
                                <div class="form-group">
                                    <label><i class="fas fa-clock"></i> Preferred Time</label>
                                    <input type="time" name="preferred_time" required>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>Special Requests or Notes (Optional)</label>
                                <textarea name="notes" rows="3"
                                          placeholder="Share any special requirements or preferences"></textarea>
                            </div>

                            <button type="submit" class="form-submit">
                                <i class="fas fa-shopping-cart"></i> Add to Cart
                            </button>
                        </form>

                        <% if (session.getAttribute("userName") == null) { %>
                        <p style="text-align:center;margin-top:0.75rem;color:#64748b;font-size:0.9rem;">
                            Please <a href="login.jsp" style="color:#10b981;font-weight:600;">login</a>
                            to confirm your booking.
                        </p>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<jsp:include page="footer.jsp" />

</body>
</html>