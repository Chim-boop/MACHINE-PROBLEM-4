<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="MP4.model.Product"%>
<%
    String roleObj = (String) session.getAttribute("role");
    String currentRole = (roleObj == null || roleObj.trim().isEmpty()) ? "guest" : roleObj.trim();

    String currency = (String) session.getAttribute("currencySymbol");
    if (currency == null || currency.trim().isEmpty()) {
        currency = "₱";
    }

    @SuppressWarnings("unchecked")
    Map<String, Integer> cart = (Map<String, Integer>) session.getAttribute("cart");
    int totalCartItems = 0;
    if (cart != null) {
        for (int qty : cart.values()) {
            totalCartItems += qty;
        }
    }

    List<Product> products = Product.getSampleProducts();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Catalog — Online Shopping Cart</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: Arial, sans-serif;
            background: #f5f7fa;
            color: #1f2937;
            line-height: 1.5;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        .nav-bar {
            background: #ffffff;
            border-bottom: 1px solid #e5e7eb;
            padding: 0.75rem 1.5rem;
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 0.75rem;
        }
        .nav-links {
            display: flex;
            flex-wrap: wrap;
            gap: 1rem;
            align-items: center;
        }
        .nav-links a {
            text-decoration: none;
            color: #1e3a5f;
            font-weight: bold;
        }
        main {
            flex: 1;
            max-width: 1100px;
            width: 100%;
            margin: 1.5rem auto;
            padding: 0 1.25rem;
        }
        .banner {
            background: #eef4ff;
            border-left: 4px solid #2563eb;
            padding: 0.85rem 1rem;
            border-radius: 6px;
            margin-bottom: 1.25rem;
        }
        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
            gap: 1.25rem;
        }
        .card {
            background: #ffffff;
            border-radius: 8px;
            padding: 1.15rem;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.06);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            gap: 0.75rem;
        }
        .category {
            font-size: 0.8rem;
            text-transform: uppercase;
            color: #6b7280;
            font-weight: bold;
        }
        .price {
            font-size: 1.15rem;
            font-weight: bold;
            color: #1e3a5f;
        }
        .stock-ok { color: #15803d; font-size: 0.85rem; }
        .stock-low { color: #b45309; font-size: 0.85rem; font-weight: bold; }
        .add-form {
            display: flex;
            gap: 0.5rem;
            align-items: center;
            margin-top: 0.5rem;
        }
        .add-form input[type="number"] {
            width: 64px;
            padding: 0.45rem;
            border: 1px solid #cbd5e1;
            border-radius: 5px;
        }
        .btn {
            background: #2563eb;
            color: #ffffff;
            border: none;
            padding: 0.5rem 0.9rem;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
            text-decoration: none;
            display: inline-block;
        }
        .btn:hover { background: #1d4ed8; }
        @media (max-width: 600px) {
            .nav-bar { flex-direction: column; align-items: flex-start; }
        }
    </style>
</head>
<body>

    <jsp:include page="header.jsp" />

    <nav class="nav-bar">
        <div class="nav-links">
            <a href="catalog.jsp">Catalog</a>
            <a href="cart.jsp">Cart (<%= totalCartItems %>)</a>
            <a href="<%= request.getContextPath() %>/cart.jsp">Cart (Absolute)</a>
            <% if ("customer".equalsIgnoreCase(currentRole)) { %>
                <a href="<%= request.getContextPath() %>/checkout.jsp">Checkout</a>
            <% } else { %>
                <a href="<%= request.getContextPath() %>/login.jsp">Login</a>
            <% } %>
        </div>
        <div>Role: <strong><%= currentRole %></strong></div>
    </nav>

    <main>
        <h1>Product Catalog</h1>

        <%-- SCRIPTLET 1: Role-based banner --%>
        <%
            if ("customer".equalsIgnoreCase(currentRole)) {
        %>
            <div class="banner">
                Signed in as <strong>Customer</strong>. Add items to your cart and proceed to checkout whenever ready.
            </div>
        <%
            } else {
        %>
            <div class="banner">
                Browsing as <strong>Guest</strong>. You can add items to your cart or sign in to continue to checkout.
            </div>
        <%
            }
        %>

        <div class="grid">
            <%-- SCRIPTLET 2: Product list rendering loop --%>
            <%
                for (Product p : products) {
                    int inCartQty = (cart != null && cart.containsKey(p.getId())) ? cart.get(p.getId()) : 0;
            %>
                <div class="card">
                    <div>
                        <div class="category"><%= p.getCategory() %></div>
                        <h2><%= p.getName() %></h2>
                        <div class="price"><%= currency %><%= String.format("%,.2f", p.getPrice()) %></div>

                        <% if (p.getStock() <= 8) { %>
                            <p class="stock-low">Low stock: <%= p.getStock() %> left</p>
                        <% } else { %>
                            <p class="stock-ok">In stock: <%= p.getStock() %> available</p>
                        <% } %>

                        <% if (inCartQty > 0) { %>
                            <p style="font-size: 0.85rem; color: #374151;">In cart: <strong><%= inCartQty %></strong></p>
                        <% } %>
                    </div>

                    <form class="add-form" action="<%= request.getContextPath() %>/CartServlet" method="post">
                        <input type="hidden" name="action" value="add">
                        <input type="hidden" name="productId" value="<%= p.getId() %>">
                        <input type="hidden" name="redirect" value="catalog">
                        <input type="number" name="quantity" value="1" min="1" max="<%= p.getStock() %>">
                        <button type="submit" class="btn">Add to Cart</button>
                    </form>
                </div>
            <%
                }
            %>
        </div>
    </main>

    <jsp:include page="footer.jsp" />

</body>
</html>