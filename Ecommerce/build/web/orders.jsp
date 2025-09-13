<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, model.Order, model.OrderItem, model.User" %>
<%
    // Check if user is logged in
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Orders should be set by OrderServlet
    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Orders</title>
    <style>
        /* General Body Styles */
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f9fa;
            color: #343a40;
            line-height: 1.6;
        }

        /* Main Container for Centering Content */
        .container {
            max-width: 900px;
            margin: 20px auto;
            padding: 20px;
        }

        /* Header Styles */
        h1 {
            color: #0056b3;
            text-align: center;
            margin-bottom: 1rem;
        }

        /* Navigation Bar */
        nav {
            background-color: #343a40;
            padding: 1rem 0;
            text-align: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }

        nav a {
            color: #ffffff;
            margin: 0 15px;
            text-decoration: none;
            font-weight: 500;
            font-size: 1.1em;
            padding: 8px 12px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }

        nav a:hover {
            background-color: #495057;
            color: #fff;
        }
        
        /* Order Card */
        .order-card {
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            padding: 20px;
            margin-bottom: 25px;
        }
        
        .order-card h3 {
            margin-top: 0;
            color: #0056b3;
            border-bottom: 1px solid #dee2e6;
            padding-bottom: 10px;
            margin-bottom: 10px;
        }
        
        .order-card .status {
            font-weight: bold;
            color: #28a745;
            margin-bottom: 15px;
        }

        /* Order Items Table */
        .order-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        .order-table th, .order-table td {
            padding: 10px 12px;
            text-align: left;
            border-bottom: 1px solid #e9ecef;
        }

        .order-table th {
            background-color: #f8f9fa;
            font-weight: 600;
        }

        /* Order Total */
        .order-total {
            text-align: right;
            margin-top: 15px;
            font-size: 1.2em;
            font-weight: bold;
            color: #343a40;
        }

        /* No Orders Message */
        .no-orders {
            text-align: center;
            font-size: 1.2em;
            color: #6c757d;
            padding: 50px;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
        }
        
        .no-orders a {
            color: #007bff;
            font-weight: bold;
            text-decoration: none;
        }
        
        .no-orders a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<nav>
    <a href="index.jsp">Home</a> |
    <a href="ProductServlet">Products</a> |
    <a href="cart.jsp">Cart</a> |
    <a href="LogoutServlet">Logout</a>
</nav>

<div class="container">
    <h1>My Orders</h1>

    <% if (orders == null || orders.isEmpty()) { %>
        <p class="no-orders">You have no orders yet. <a href="ProductServlet">Shop now</a>!</p>
    <% } else { %>
        <% for (Order order : orders) { %>
            <div class="order-card">
                <h3>Order #<%= order.getId() %> | Date: <%= order.getCreatedAt() %></h3>
                <p class="status">Status: <%= order.getStatus() %></p>

                <table class="order-table">
                    <thead>
                        <tr>
                            <th>Product</th>
                            <th>Price (₹)</th>
                            <th>Quantity</th>
                            <th>Subtotal</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% double total = 0;
                           for (OrderItem item : order.getItems()) {
                               double subtotal = item.getQuantity() * item.getPriceAtPurchase();
                               total += subtotal;
                        %>
                            <tr>
                                <td><%= item.getProductName() %></td>
                                <td><%= item.getPriceAtPurchase() %></td>
                                <td><%= item.getQuantity() %></td>
                                <td><%= String.format("%.2f", subtotal) %></td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
                <p class="order-total"><strong>Total: ₹<%= String.format("%.2f", total) %></strong></p>
            </div>
        <% } %>
    <% } %>
</div>

</body>
</html>
