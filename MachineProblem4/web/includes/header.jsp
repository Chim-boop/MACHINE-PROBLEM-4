<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<header class="site-header">
    <div class="header-inner">
        <div class="course-info">
            <strong>ICS2608 - 2CSB</strong>
            <span>Online Shopping Cart</span>
        </div>
        <nav class="nav-links">
            <a href="<%= request.getContextPath() %>/index.jsp">Home</a>
            <a href="<%= request.getContextPath() %>/catalog.jsp">Catalog</a>
            <a href="<%= request.getContextPath() %>/cart.jsp">Cart</a>
            <a href="<%= request.getContextPath() %>/login.jsp">Login</a>
        </nav>
    </div>
    <div class="team-bar">
        <span><strong>Team Members:</strong></span>
        <span>Era, Joachim</span> |
        <span>Mirasol, Khristine</span> |
        <span>Decepida, Carlo</span> |
        <span>Pado, Arvin</span>
    </div>
</header>