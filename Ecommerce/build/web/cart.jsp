<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, model.Product, model.User" %>
<%
    // Get logged-in user
    User currentUser = (User) session.getAttribute("currentUser");

    // Product list should be set by a ProductServlet or similar
    List<Product> products = (List<Product>) request.getAttribute("products");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Products</title>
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
            max-width: 1200px;
            margin: 20px auto;
            padding: 20px;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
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
        
        /* Horizontal Rule */
        hr {
            border: 0;
            height: 1px;
            background: #dee2e6;
            margin: 20px 0;
        }

        /* Products Table */
        .products-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .products-table th, .products-table td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #dee2e6;
        }

        .products-table th {
            background-color: #e9ecef;
            font-weight: 600;
        }

        .products-table tr:nth-of-type(even) {
            background-color: #f8f9fa;
        }

        .products-table tr:hover {
            background-color: #f1f3f5;
        }

        /* Action Form Elements */
        .products-table input[type="number"] {
            width: 60px;
            padding: 8px;
            border: 1px solid #ced4da;
            border-radius: 4px;
            margin-right: 10px;
        }

        .products-table button {
            padding: 8px 12px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 0.9em;
            transition: background-color 0.3s ease;
        }

        .products-table button:hover {
            background-color: #0056b3;
        }
        
        .login-link a {
            color: #007bff;
            font-weight: bold;
            text-decoration: none;
        }
        
        .login-link a:hover {
            text-decoration: underline;
        }

        .no-products {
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
    <% if (currentUser != null) { %>
        <a href="cart.jsp">Cart</a> |
        <a href="orders.jsp">My Orders</a> |
        <a href="LogoutServlet">Logout</a>
    <% } else { %>
        <a href="login.jsp">Login</a> |
        <a href="register.jsp">Register</a>
    <% } %>
</nav>

<div class="container">
    <h1>All Products</h1>
    <hr>

    <% if (products == null || products.isEmpty()) { %>
        <p class="no-products">No products available at the moment.</p>
    <% } else { %>
        <table class="products-table">
            <thead>
                <tr>
                    <th>Product</th>
                    <th>Description</th>
                    <th>Price (₹)</th>
                    <th>Stock</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% for (Product p : products) { %>
                    <tr>
                        <td><%= p.getName() %></td>
                        <td><%= p.getDescription() %></td>
                        <td><%= p.getPrice() %></td>
                        <td><%= p.getStock() %></td>
                        <td>
                            <% if (currentUser != null) { %>
                                <form action="CartServlet" method="post" style="display:flex; align-items: center;">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="<%= p.getId() %>">
                                    <input type="number" name="quantity" value="1" min="1" max="<%= p.getStock() %>">
                                    <button type="submit">Add to Cart</button>
                                </form>
                            <% } else { %>
                                <p class="login-link"><a href="login.jsp">Login to buy</a></p>
                            <% } %>
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    <% } %>
</div>

</body>
</html>
