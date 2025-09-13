<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.User" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
%>
<!DOCTYPE html>
<html>
<head>
    <title>E-Commerce Home</title>
    <style>
        /* General Body Styles - Lilac Theme */
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f3f9; /* Light lilac background */
            color: #4c4c4c;
            line-height: 1.6;
        }

        /* Main Container for Centering Content */
        .container {
            max-width: 1100px;
            margin: 20px auto;
            padding: 20px;
            background-color: #ffffff;
            border-radius: 12px;
            box-shadow: 0 6px 12px rgba(0,0,0,0.08);
            text-align: center;
        }

        /* Header Styles */
        h1 {
            color: #7f6a9c; /* Darker lilac */
            margin-bottom: 0.5rem;
            text-align: center;
        }
        
        h2 {
           color: #5e517a;
        }

        /* Navigation Bar - Lilac Header */
        nav {
            background: linear-gradient(135deg, #a991d4, #8a7fb0); /* Lilac gradient */
            padding: 1rem 0;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        nav a {
            color: #ffffff;
            margin: 0 10px;
            text-decoration: none;
            font-weight: 500;
            font-size: 1.1em;
            padding: 10px 18px;
            border-radius: 20px;
            background-color: rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }

        /* Interactive "Pop" effect on hover */
        nav a:hover {
            background-color: rgba(255, 255, 255, 0.25);
            transform: scale(1.1) translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }
        
        /* Welcome Message */
        .welcome-message {
            font-size: 1.2em;
            color: #6c757d;
            margin: 30px 0;
        }
        
        .welcome-message strong {
            color: #a991d4; /* Lilac for user's name */
        }

        .welcome-message a {
            color: #a991d4;
            text-decoration: none;
            font-weight: bold;
        }

        .welcome-message a:hover {
            text-decoration: underline;
        }

        /* Categories Section */
        .categories ul {
            list-style-type: none;
            padding: 0;
            display: flex;
            justify-content: center;
            gap: 25px;
            margin-top: 20px;
        }

        .categories a {
            display: block;
            padding: 15px 35px;
            background-color: #ffffff;
            color: #a991d4;
            text-decoration: none;
            border: 2px solid #e6e0f0;
            border-radius: 8px;
            font-weight: bold;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            transition: all 0.2s ease;
        }

        .categories a:hover {
            transform: translateY(-4px);
            box-shadow: 0 5px 12px rgba(0,0,0,0.1);
            background-color: #a991d4;
            color: #ffffff;
            border-color: #a991d4;
        }
        
        /* Footer */
        footer {
            text-align: center;
            padding: 20px;
            margin-top: 30px;
            background-color: #ffffff;
            color: #7f6a9c;
            font-size: 0.9em;
        }

    </style>
</head>
<body>

<h1>Welcome to Our E-Commerce Store</h1>

<nav>
    <a href="index.jsp">Home</a>
    <a href="ProductServlet">Products</a>
    <% if (currentUser != null) { %>
        <a href="cart.jsp">Cart</a>
        <a href="orders.jsp">My Orders</a>
        <a href="LogoutServlet">Logout</a>
    <% } else { %>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
    <% } %>
</nav>

<div class="container">
    <div class="welcome-message">
        <% if (currentUser != null) { %>
            <p>Hello, <strong><%= currentUser.getName() %></strong>! Welcome back.</p>
        <% } else { %>
            <p>Hello, everyone! Please <a href="login.jsp">login</a> or <a href="register.jsp">register</a> to start shopping.</p>
        <% } %>
    </div>
    
    <div class="categories">
        <h2>Featured Categories</h2>
        <ul>
            <li><a href="ProductServlet?category=1">Electronics</a></li>
            <li><a href="ProductServlet?category=2">Books</a></li>
            <li><a href="ProductServlet?category=3">Clothing</a></li>
        </ul>
    </div>
</div>

<footer>
    &copy; 2025 Your E-Commerce Store. All Rights Reserved.
</footer>

</body>
</html>

