package MP4.servlet;

import MP4.model.Product;
import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class CartServlet extends HttpServlet {

    private double taxRate = 0.12;
    private double shippingFee = 100.00;
    private String currencySymbol = "₱";

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);

        String taxParam = config.getInitParameter("taxRate");
        String shippingParam = config.getInitParameter("shippingFee");
        String currencyParam = config.getInitParameter("currencySymbol");

        if (taxParam != null && !taxParam.trim().isEmpty()) {
            try {
                taxRate = Double.parseDouble(taxParam.trim());
            } catch (NumberFormatException e) {
                
            }
        }

        if (shippingParam != null && !shippingParam.trim().isEmpty()) {
            try {
                shippingFee = Double.parseDouble(shippingParam.trim());
            } catch (NumberFormatException e) {
               
            }
        }

        if (currencyParam != null && !currencyParam.trim().isEmpty()) {
            currencySymbol = currencyParam.trim();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        @SuppressWarnings("unchecked")
        Map<String, Integer> cart = (Map<String, Integer>) session.getAttribute("cart");
        if (cart == null) {
            cart = new LinkedHashMap<>();
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");
        String productId = request.getParameter("productId");
        String quantityParam = request.getParameter("quantity");

        if ("add".equals(action)) {
            Product product = Product.findById(productId);
            if (product != null && product.getStock() > 0) {
                int addQty = parseIntOrDefault(quantityParam, 1);
                if (addQty > 0) {
                    int currentQty = cart.getOrDefault(productId, 0);
                    int updatedQty = Math.min(currentQty + addQty, product.getStock());
                    cart.put(productId, updatedQty);
                }
            }
        } else if ("update".equals(action)) {
            Product product = Product.findById(productId);
            if (product != null) {
                int newQty = parseIntOrDefault(quantityParam, 0);
                if (newQty <= 0) {
                    cart.remove(productId);
                } else {
                    cart.put(productId, Math.min(newQty, product.getStock()));
                }
            }
        } else if ("remove".equals(action) && productId != null) {
            cart.remove(productId);
        } else if ("clear".equals(action)) {
            cart.clear();
        }
        session.setAttribute("taxRate", taxRate);
        session.setAttribute("shippingFee", shippingFee);
        session.setAttribute("currencySymbol", currencySymbol);

        String redirect = request.getParameter("redirect");
        if ("cart".equals(redirect)) {
            response.sendRedirect(request.getContextPath() + "/cart.jsp");
        } else {
            response.sendRedirect(request.getContextPath() + "/catalog.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/catalog.jsp");
    }

    private int parseIntOrDefault(String raw, int defaultValue) {
        if (raw == null || raw.trim().isEmpty()) {
            return defaultValue;
        }
        try {
            return Integer.parseInt(raw.trim());
        } catch (NumberFormatException e) {
            return defaultValue;
        }
    }
}