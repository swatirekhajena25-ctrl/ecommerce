<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Registration</title>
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

        /* Main Container for the Form */
        .container {
            max-width: 450px;
            margin: 20px auto;
            padding: 30px;
            background-color: #ffffff;
            border-radius: 12px;
            box-shadow: 0 6px 12px rgba(0,0,0,0.08);
            text-align: center;
        }

        /* Header Styles */
        h1 {
            color: #7f6a9c; /* Darker lilac */
            margin-bottom: 1.5rem;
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
        
        /* Form Styling */
        .register-form {
            text-align: left;
            margin-top: 20px;
        }

        .register-form label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #5e517a; /* Dark lilac text for labels */
        }

        .register-form input[type="email"],
        .register-form input[type="password"],
        .register-form input[type="text"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #c9b8e4; /* Lilac border */
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 1em;
            transition: all 0.3s ease;
        }

        .register-form input[type="email"]:focus,
        .register-form input[type="password"]:focus,
        .register-form input[type="text"]:focus {
            outline: none;
            border-color: #a991d4;
            box-shadow: 0 0 8px rgba(169, 145, 212, 0.5);
        }

        .register-form button {
            width: 100%;
            padding: 14px;
            background-color: #a991d4; /* Primary lilac */
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 1.1em;
            font-weight: bold;
            transition: all 0.3s ease;
        }

        .register-form button:hover {
            background-color: #7f6a9c; /* Darker lilac on hover */
            transform: scale(1.02);
        }
        
        /* Message Styles */
        .message {
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 20px;
            text-align: center;
        }

        .error-message {
            color: #9b2c2c;
            background-color: #fed7d7;
            border: 1px solid #fbb6b6;
        }

        .success-message {
            color: #2f855a;
            background-color: #c6f6d5;
            border: 1px solid #9ae6b4;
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

<nav>
    <a href="index.jsp">Home</a>
    <a href="ProductServlet">Products</a>
    <a href="login.jsp">Login</a>
</nav>

<div class="container">
    <h1>Create an Account</h1>

    <!-- Show error or success messages -->
    <%
        String error = (String) request.getAttribute("error");
        String success = (String) request.getAttribute("success");
        if (error != null) {
    %>
        <p class="message error-message"><%= error %></p>
    <%
        } else if (success != null) {
    %>
        <p class="message success-message"><%= success %></p>
    <%
        }
    %>

    <form class="register-form" action="RegisterServlet" method="post">
        <label for="name">Name:</label>
        <input type="text" id="name" name="name" required>

        <label for="email">Email:</label>
        <input type="email" id="email" name="email" required>

        <label for="password">Password:</label>
        <input type="password" id="password" name="password" required>
        
        <label for="phone">Phone:</label>
        <input type="text" id="phone" name="phone">

        <button type="submit">Register</button>
    </form>
</div>


</body>
</html>

