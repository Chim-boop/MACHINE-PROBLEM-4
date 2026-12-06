<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.time.LocalDateTime, java.time.format.DateTimeFormatter" %>
<%
    String pattern = (String) application.getAttribute("dateTimePattern");
    DateTimeFormatter formatter = (pattern != null)
            ? DateTimeFormatter.ofPattern(pattern)
            : DateTimeFormatter.ofPattern("MMMM dd, yyyy hh:mm:ss a");
    String currentDateTime = LocalDateTime.now().format(formatter);
%>
<footer class="site-footer">
    <div class="footer-inner">
        <span><strong>Machine Problem:</strong> MP4</span>
        <span><strong>Current Date &amp; Time:</strong> <%= currentDateTime %></span>
    </div>
</footer>