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
    if (userName == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Map<String,String>> cart = (List<Map<String,String>>) session.getAttribute("cart");
    if (cart == null) {
        cart = new ArrayList<Map<String,String>>();
    }

    String removeId = request.getParameter("remove");
    if (removeId != null && !removeId.isEmpty()) {
        try {
            int idx = Integer.parseInt(removeId);
            if (idx >= 0 && idx < cart.size()) {
                cart.remove(idx);
                session.setAttribute("cart", cart);
            }
        } catch (NumberFormatException e) { }
    }

    double total = 0;
    for (Map<String,String> item : cart) {
        double price = Double.parseDouble(item.get("price"));
        int qty = Integer.parseInt(item.get("quantity"));
        total += price * qty;
    }

    String message = "";
    String messageType = "";
    if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("checkout") != null) {
        if (cart.isEmpty()) {
            message = "Your cart is empty!";
            messageType = "error";
        } else {
            List<Map<String,Object>> bookings =
                (List<Map<String,Object>>) session.getAttribute("bookings");
            if (bookings == null) bookings = new ArrayList<Map<String,Object>>();

            Map<String,Object> booking = new HashMap<String,Object>();
            booking.put("bookingDate",
                new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()));
            booking.put("items", new ArrayList<Map<String,String>>(cart));
            booking.put("total", total);
            booking.put("status", "Confirmed");
            bookings.add(booking);

            session.setAttribute("bookings", bookings);
            cart.clear();
            session.setAttribute("cart", cart);

            message = "Booking confirmed! Thank you for choosing SilverCare.";
            messageType = "success";
        }
    }

    double gst = total * 0.08;
    double grandTotal = total + gst;
%>

<div style="min-height:calc(100vh - 400px);padding:3rem 2rem;background:#f8fafc;">
    <div class="container">
        <h1 style="font-size:2.5rem;font-weight:800;color:#0f172a;margin-bottom:2rem;">
            <i class="fas fa-shopping-cart"></i> My Cart
        </h1>

        <% if (!message.isEmpty()) { %>
        <div class="alert alert-<%= "success".equals(messageType) ? "success" : "error" %>">
            <i class="fas fa-<%= "success".equals(messageType) ? "check-circle" : "exclamation-circle" %>"></i>
            <%= message %>
        </div>
        <% } %>

        <% if (cart.isEmpty()) { %>
        <div style="text-align:center;padding:4rem 2rem;">
            <div style="width:120px;height:120px;background:#f1f5f9;border-radius:50%;
                        display:flex;align-items:center;justify-content:center;
                        margin:0 auto 1.5rem;font-size:3.5rem;color:#94a3b8;">
                <i class="fas fa-shopping-cart"></i>
            </div>
            <h2 style="font-size:1.75rem;font-weight:700;color:#0f172a;margin-bottom:0.5rem;">
                Your cart is empty
            </h2>
            <p style="color:#64748b;margin-bottom:2rem;font-size:1.05rem;">
                Start adding services to book care for your loved ones.
            </p>
            <a href="services.jsp" class="btn btn-primary" style="font-size:1.05rem;">
                <i class="fas fa-search"></i> Browse Services
            </a>
        </div>
        <% } else { %>

        <div class="cart-grid">
            <div class="cart-items">
                <h2 style="font-size:1.5rem;font-weight:700;margin-bottom:1.5rem;color:#0f172a;">
                    Cart Items (<%= cart.size() %>)
                </h2>

                <% for (int i = 0; i < cart.size(); i++) {
                    Map<String,String> item = cart.get(i);
                    double price = Double.parseDouble(item.get("price"));
                    int qty = Integer.parseInt(item.get("quantity"));
                    double subtotal = price * qty;
                %>
                <div class="cart-item" id="cart-item-<%= i %>">
                    <img src="<%= item.get("imageUrl") %>" alt="<%= item.get("serviceName") %>"
                         class="cart-item-image" />
                    <div class="cart-item-details">
                        <h4><%= item.get("serviceName") %></h4>
                        <p style="color:#64748b;margin-bottom:0.35rem;"><%= item.get("duration") %></p>
                        <p style="color:#475569;font-size:0.9rem;">
                            <i class="fas fa-calendar"></i>
                            <%= item.get("preferredDate") %> at <%= item.get("preferredTime") %>
                        </p>
                        <% String notes = item.get("notes");
                           if (notes != null && !notes.trim().isEmpty()) { %>
                        <p style="color:#64748b;font-size:0.85rem;margin-top:0.35rem;">
                            <i class="fas fa-sticky-note"></i> <%= notes %>
                        </p>
                        <% } %>
                        <div style="margin-top:0.75rem;">
                            <span class="item-price"
                                  style="font-weight:700;color:#10b981;font-size:1.1rem;">
                                $<%= price %>
                            </span>
                            <span style="color:#64748b;">
                                × <span id="quantity-<%= i %>"><%= qty %></span>
                            </span>
                            <span class="item-subtotal"
                                  style="font-weight:700;color:#0f172a;margin-left:0.75rem;">
                                $<%= String.format("%.2f", subtotal) %>
                            </span>
                        </div>
                    </div>
                    <div class="cart-item-actions">
                        <a href="cart.jsp?remove=<%= i %>"
                           class="btn btn-danger"
                           onclick="return confirm('Remove this item from cart?')"
                           style="padding:0.5rem 1rem;font-size:0.9rem;">
                            <i class="fas fa-trash"></i> Remove
                        </a>
                    </div>
                </div>
                <% } %>
            </div>

            <div class="cart-summary card">
                <div class="card-body">
                    <h3><i class="fas fa-receipt"></i> Order Summary</h3>

                    <div class="summary-row">
                        <span>Subtotal:</span>
                        <span>$<%= String.format("%.2f", total) %></span>
                    </div>
                    <div class="summary-row">
                        <span>Service Fee:</span>
                        <span>$0.00</span>
                    </div>
                    <div class="summary-row">
                        <span>Tax (GST 8%):</span>
                        <span>$<%= String.format("%.2f", gst) %></span>
                    </div>
                    <div class="summary-row total">
                        <span>Total:</span>
                        <span id="cart-total">$<%= String.format("%.2f", grandTotal) %></span>
                    </div>

                    <form method="POST" action="cart.jsp">
                        <input type="hidden" name="checkout" value="true">
                        <button type="submit" class="btn btn-primary"
                                style="width:100%;justify-content:center;margin-top:1.5rem;
                                       padding:1rem;font-size:1.05rem;">
                            <i class="fas fa-check-circle"></i> Confirm Booking
                        </button>
                    </form>

                    <a href="services.jsp" class="btn btn-secondary"
                       style="width:100%;justify-content:center;margin-top:1rem;">
                        <i class="fas fa-plus"></i> Add More Services
                    </a>

                    <div style="margin-top:2rem;padding:1rem;background:#ecfdf5;
                                border-radius:10px;border:1px solid #10b981;">
                        <h4 style="font-size:0.9rem;font-weight:700;color:#059669;margin-bottom:0.35rem;">
                            <i class="fas fa-shield-alt"></i> Safe &amp; Secure
                        </h4>
                        <p style="font-size:0.85rem;color:#065f46;margin:0;">
                            This is a demo booking flow for your J2EE assignment.
                            No real payments are processed.
                        </p>
                    </div>
                </div>
            </div>
        </div>
        <% } %>
    </div>
</div>

<jsp:include page="footer.jsp" />

</body>
</html>