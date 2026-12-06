package MP4.filter;

import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/** Blocks protected pages without a valid session and stops browser caching. */
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) { }

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        // No-cache: Back/Forward can't show a stale protected page after logout
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        HttpSession session = request.getSession(false);
        String username = (session == null) ? null : (String) session.getAttribute("username");
        String role = (session == null) ? null : (String) session.getAttribute("role");

        String ctx = request.getContextPath();
        String path = request.getRequestURI().substring(ctx.length());

        if (username == null) {
            response.sendRedirect(ctx + "/login.jsp?expired=1");
            return;
        }

        // Role check: customers can't open /admin/*, admins stay out of /customer/*
        if (path.startsWith("/admin") && !"Admin".equals(role)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        if (path.startsWith("/customer") && !"Customer".equals(role)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        chain.doFilter(req, res);
    }

    @Override
    public void destroy() { }
}
