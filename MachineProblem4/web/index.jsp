<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.concurrent.atomic.AtomicInteger" %>
<%
    AtomicInteger counter = (AtomicInteger) application.getAttribute("visitorCount");
    int totalVisitors = 0;
    if (counter != null) {
        totalVisitors = counter.incrementAndGet();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MP4 Online Shopping Cart - Landing Page</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">
</head>
<body>
    <jsp:include page="/includes/header.jsp" />

    <main class="main-container">
        <section class="hero-card">
            <h1>Welcome to Our Online Shopping Cart</h1>
            <p>Browse products, manage your cart, and check out smoothly.</p>
            <div class="visitor-badge">
                Total Page Visitors: <strong><%= totalVisitors %></strong>
            </div>
            <div class="cta-group">
                <a class="btn-primary" href="<%= request.getContextPath() %>/catalog.jsp">Shop Now</a>
                <a class="btn-secondary" href="<%= request.getContextPath() %>/login.jsp">Sign In</a>
            </div>
        </section>
    </main>

    <jsp:include page="/includes/footer.jsp" />
</body>
</html>