<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Customer Home</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%-- TODO: include shared header --%>
    <main class="container">
        <h1>Welcome, <%= session.getAttribute("username") %>!</h1>
        <p>Role: <%= session.getAttribute("role") %></p>
        <%-- TODO: link to Member C's product catalog --%>
        <a class="button" href="${pageContext.request.contextPath}/LogoutServlet">Logout</a>
    </main>
    <%-- TODO: include shared footer --%>
</body>
</html>
