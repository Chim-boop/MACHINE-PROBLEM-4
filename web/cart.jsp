<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.Map"%>
<%@page import="MP4.model.Product"%>
<%
    @SuppressWarnings("unchecked")
    Map<String, Integer> cart = (Map<String, Integer>) session.getAttribute("cart");

    String currency = (String) session.getAttribute("currencySymbol");
    if (currency == null || currency.trim().isEmpty()) {
        currency = "₱";
    }

    Double taxObj = (Double) session.getAttribute("taxRate");
    double taxRate = (taxObj != null) ? taxObj : 0.12;

    Double shipObj = (Double) session.getAttribute("shippingFee");
    double shippingFee = (shipObj != null) ? shipObj : 100.00;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart — Online Shopping Cart</title>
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
            gap: 1rem;
        }
        .nav-bar a {
            text-decoration: none;
            color: #1e3a5f;
            font-weight: bold;
        }
        main {
            flex: 1;
            max-width: 1000px;
            width: 100%;
            margin: 1.5rem auto;
            padding: 0 1.25rem;
        }
        .table-wrap {
            background: #ffffff;
            border-radius: 8px;
            padding: 1rem;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.06);
            overflow-x: auto;
            margin-top: 1rem;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 600px;
        }
        th, td {
            padding: 0.75rem;
            border-bottom: 1px solid #e5e7eb;
            text-align: left;
        }
        th { background: #f8fafc; color: #1e3a5f; }
        .summary {
            background: #ffffff;
            border-radius: 8px;
            padding: 1.25rem;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.06);
            margin-top: 1.25rem;
        }
        .summary p { margin-bottom: 0.4rem; }
        .grand-total { font-size: 1.2rem; font-weight: bold; color: #1e3a5f; margin-top: 0.5rem; }
        .btn {
            background: #2563eb;
            color: #ffffff;
            border: none;
            padding: 0.45rem 0.8rem;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
            text-decoration: none;
            display: inline-block;
        }
        .btn.danger { background: #dc2626; }
        .btn.secondary { background: #4b5563; }
        .inline-form { display: inline-flex; gap: 0.4rem; align-items: center; }
        .qty-input { width: 60px; padding: 0.35rem; border: 1px solid #cbd5e1; border-radius: 4px; }
        .actions-row { display: flex; flex-wrap: wrap; gap: 0.75rem; margin-top: 1rem; }
    </style>
</head>
<body>

    <jsp:include page="header.jsp" />

    <nav class="nav-bar">
        <a href="catalog.jsp">Catalog</a>
        <a href="cart.jsp">Shopping Cart</a>
        <a href="<%= request.getContextPath() %>/checkout.jsp">Checkout</a>
    </nav>

    <main>
        <h1>Your Shopping Cart</h1>

        <%-- SCRIPTLET 3: Cart item loop and subtotal/tax/shipping/grand total calculation --%>
        <%
            if (cart == null || cart.isEmpty()) {
        %>
            <div class="summary">
                <p>Your cart is empty.</p>
                <div class="actions-row">
                    <a href="catalog.jsp" class="btn">Browse Catalog</a>
                </div>
            </div>
        <%
            } else {
                double subtotal = 0.0;
        %>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Product</th>
                            <th>Unit Price</th>
                            <th>Quantity</th>
                            <th>Line Total</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (Map.Entry<String, Integer> entry : cart.entrySet()) {
                                Product product = Product.findById(entry.getKey());
                                int qty = entry.getValue();
                                if (product != null) {
                                    double lineTotal = product.getPrice() * qty;
                                    subtotal += lineTotal;
                        %>
                            <tr>
                                <td><strong><%= product.getName() %></strong> (<%= product.getId() %>)</td>
                                <td><%= currency %><%= String.format("%,.2f", product.getPrice()) %></td>
                                <td>
                                    <form class="inline-form" action="<%= request.getContextPath() %>/CartServlet" method="post">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="productId" value="<%= product.getId() %>">
                                        <input type="hidden" name="redirect" value="cart">
                                        <input type="number" class="qty-input" name="quantity" value="<%= qty %>" min="0" max="<%= product.getStock() %>">
                                        <button type="submit" class="btn">Update</button>
                                    </form>
                                </td>
                                <td><%= currency %><%= String.format("%,.2f", lineTotal) %></td>
                                <td>
                                    <form class="inline-form" action="<%= request.getContextPath() %>/CartServlet" method="post">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="productId" value="<%= product.getId() %>">
                                        <input type="hidden" name="redirect" value="cart">
                                        <button type="submit" class="btn danger">Remove</button>
                                    </form>
                                </td>
                            </tr>
                        <%
                                }
                            }
                            double taxAmount = subtotal * taxRate;
                            double appliedShipping = (subtotal > 0) ? shippingFee : 0.0;
                            double grandTotal = subtotal + taxAmount + appliedShipping;
                        %>
                    </tbody>
                </table>
            </div>

            <div class="summary">
                <p>Subtotal: <strong><%= currency %><%= String.format("%,.2f", subtotal) %></strong></p>
                <p>Tax (<%= String.format("%.0f", taxRate * 100) %>%): <strong><%= currency %><%= String.format("%,.2f", taxAmount) %></strong></p>
                <p>Shipping: <strong><%= currency %><%= String.format("%,.2f", appliedShipping) %></strong></p>
                <p class="grand-total">Grand Total: <%= currency %><%= String.format("%,.2f", grandTotal) %></p>

                <div class="actions-row">
                    <form action="<%= request.getContextPath() %>/CartServlet" method="post">
                        <input type="hidden" name="action" value="clear">
                        <input type="hidden" name="redirect" value="cart">
                        <button type="submit" class="btn secondary">Clear Cart</button>
                    </form>
                    <a href="<%= request.getContextPath() %>/checkout.jsp" class="btn">Proceed to Checkout</a>
                </div>
            </div>
        <%
            }
        %>
    </main>

    <jsp:include page="footer.jsp" />

</body>
</html>