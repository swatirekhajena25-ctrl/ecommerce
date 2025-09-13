<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <style>
        
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f3f9; 
            color: #4c4c4c;
            line-height: 1.6;
        }

      
        .container {
            max-width: 450px;
            margin: 20px auto;
            padding: 30px;
            background-color: #ffffff;
            border-radius: 12px;
            box-shadow: 0 6px 12px rgba(0,0,0,0.08);
            text-align: center;
        }

        h1 {
            color: #7f6a9c; 
            margin-bottom: 1.5rem;
        }

        nav {
            background: linear-gradient(135deg, #a991d4, #8a7fb0); 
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

        nav a:hover {
            background-color: rgba(255, 255, 255, 0.25);
            transform: scale(1.1) translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }
        
      
        .login-form {
            text-align: left;
            margin-top: 20px;
        }

        .login-form label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #5e517a; 
        }

        .login-form input[type="email"],
        .login-form input[type="password"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #c9b8e4; 
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 1em;
            transition: all 0.3s ease;
        }

        .login-form input[type="email"]:focus,
        .login-form input[type="password"]:focus {
            outline: none;
            border-color: #a991d4;
            box-shadow: 0 0 8px rgba(169, 145, 212, 0.5);
        }

        .login-form button {
            width: 100%;
            padding: 14px;
            background-color: #a991d4; 
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 1.1em;
            font-weight: bold;
            transition: all 0.3s ease;
        }

        .login-form button:hover {
            background-color: #7f6a9c;
            transform: scale(1.02);
        }
        
        /* Error Message */
        .error-message {
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 20px;
            text-align: center;
            color: #9b2c2c;
            background-color: #fed7d7;
            border: 1px solid #fbb6b6;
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
    <a href="register.jsp">Register</a>
</nav>

<div class="container">
    <h1>User Login</h1>


    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
        <p class="error-message"><%= error %></p>
    <%
        }
    %>

    <form class="login-form" action="LoginServlet" method="post">
        <label for="email">Email:</label>
        <input type="email" id="email" name="email" required>

        <label for="password">Password:</label>
        <input type="password" id="password" name="password" required>

        <button type="submit">Login</button>
    </form>
</div>

<footer>

</footer>

</body>
</html>

