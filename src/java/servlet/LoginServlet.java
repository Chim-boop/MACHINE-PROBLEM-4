package MP4.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.UserStore;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = UserStore.authenticate(username, password);

        if (role == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=1");
            return;
        }

        // Discard any old session first (prevents session fixation)
        HttpSession old = request.getSession(false);
        if (old != null) old.invalidate();

        HttpSession session = request.getSession(true);
        session.setAttribute("username", username.trim().toLowerCase());
        session.setAttribute("role", role);
        session.setMaxInactiveInterval(15 * 60); // 15 minutes

        // Role-based routing: the trailing "/" triggers each folder's welcome file
        if ("Admin".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/admin/");
        } else {
            response.sendRedirect(request.getContextPath() + "/customer/");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }
}
