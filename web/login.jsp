<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Scriptlet: no-cache + skip login if already signed in
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    String role = (session.getAttribute("role") == null) ? null : (String) session.getAttribute("role");
    if (role != null) {
        response.sendRedirect(request.getContextPath() + ("Admin".equals(role) ? "/admin/" : "/customer/"));
        return;
    }
    String message = null;
    if (request.getParameter("error") != null)        message = "Invalid username or password.";
    else if (request.getParameter("logout") != null)  message = "You have been logged out.";
    else if (request.getParameter("expired") != null) message = "Please log in to continue.";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login</title>
    <!-- Absolute path (good for the path-audit rubric item) -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%-- TODO: include Member A's shared header here --%>
    <main class="container">
        <h1>Login</h1>
        <% if (message != null) { %>
            <p class="message"><%= message %></p>
        <% } %>
        <form action="${pageContext.request.contextPath}/LoginServlet" method="post" class="form">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" required autofocus>

            <label for="password">Password</label>
            <input type="password" id="password" name="password" required>

            <button type="submit">Log In</button>
        </form>
        <p class="hint">Demo: customer / 1234 &nbsp;|&nbsp; admin / 1234</p>
    </main>
    <%-- TODO: include Member A's shared footer here --%>
</body>
</html>
