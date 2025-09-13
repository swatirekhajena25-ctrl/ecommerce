<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, model.CartItem, model.User" %>
<%
    // Check if user is logged in
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Cart items (set by CheckoutServlet or CartServlet)
    List<CartItem> cartItems = (List<CartItem>) session.getAttribute("cart"); // Corrected to get cart from session
%>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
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
            max-width: 800px;
            margin: 20px auto;
            padding: 20px;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        /* Header Styles */
        h1, h2, h3 {
            color: #0056b3;
            text-align: center;
        }
        
        h2 {
            border-bottom: 1px solid #dee2e6;
            padding-bottom: 10px;
            margin-bottom: 20px;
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

        /* Order Summary Table */
        .summary-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        .summary-table th, .summary-table td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #dee2e6;
        }

        .summary-table th {
            background-color: #e9ecef;
            font-weight: 600;
        }

        /* Total Price */
        .total-price {
            text-align: right;
            font-size: 1.3em;
            font-weight: bold;
            margin: 20px 0;
        }

        /* Checkout Form */
        .checkout-form {
            margin-top: 30px;
        }
        
        .checkout-form label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #495057;
        }

        .checkout-form input[type="text"],
        .checkout-form textarea,
        .checkout-form select {
            width: 100%;
            padding: 12px;
            margin-bottom: 15px;
            border: 1px solid #ced4da;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 1em;
        }

        .checkout-form input[type="text"]:focus,
        .checkout-form textarea:focus,
        .checkout-form select:focus {
            border-color: #80bdff;
            outline: 0;
            box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25);
        }

        .checkout-form button {
            width: 100%;
            padding: 15px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1.2em;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }

        .checkout-form button:hover {
            background-color: #218838;
        }
        
        /* Empty Cart Message */
        .empty-cart {
            text-align: center;
            font-size: 1.2em;
            color: #6c757d;
            padding: 40px;
        }

    </style>
</head>
<body>

<nav>
    <a href="index.jsp">Home</a> |
    <a href="ProductServlet">Products</a> |
    <a href="cart.jsp">Cart</a> |
    <a href="orders.jsp">My Orders</a> |
    <a href="LogoutServlet">Logout</a>
</nav>

<div class="container">
    <h1>Checkout</h1>

    <% if (cartItems == null || cartItems.isEmpty()) { %>
        <p class="empty-cart">Your cart is empty. <a href="ProductServlet">Shop now</a>!</p>
    <% } else { 
        double total = 0;
    %>
        <h2>Order Summary</h2>
        <table class="summary-table">
            <thead>
                <tr>
                    <th>Product</th>
                    <th>Price (₹)</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                </tr>
            </thead>
            <tbody>
                <% for (CartItem item : cartItems) {  
                    double subtotal = item.getProduct().getPrice() * item.getQuantity();
                    total += subtotal;
                %>
                    <tr>
                        <td><%= item.getProduct().getName() %></td>
                        <td><%= String.format("%.2f", item.getProduct().getPrice()) %></td>
                        <td><%= item.getQuantity() %></td>
                        <td><%= String.format("%.2f", subtotal) %></td>
                    </tr>
                <% } %>
            </tbody>
        </table>
        <h3 class="total-price">Total: ₹<%= String.format("%.2f", total) %></h3>

        <form action="OrderServlet" method="post" class="checkout-form">
            <h2>Delivery Details</h2>
            <input type="hidden" name="action" value="placeOrder">
            
            <label for="fullname">Full Name:</label>
            <input type="text" id="fullname" name="fullname" value="<%= currentUser.getName() %>" required>
            
            <label for="address">Address:</label>
            <textarea id="address" name="address" rows="3" required></textarea>
            
            <label for="phone">Phone:</label>
            <input type="text" id="phone" name="phone" value="<%= currentUser.getPhone() != null ? currentUser.getPhone() : "" %>" required>
            
            <label for="paymentMethod">Payment Method:</label>
            <select id="paymentMethod" name="paymentMethod" required>
                <option value="COD">Cash on Delivery</option>
                <option value="UPI">UPI</option>
                <option value="CARD">Card</option>
            </select>
            
            <button type="submit">Place Order</button>
        </form>
    <% } %>
</div>

</body>
</html>
