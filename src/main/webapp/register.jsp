<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - Lost and Found</title>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #f6f0ff, #fff8fc);
        }

        .navbar {
            background: linear-gradient(90deg, #b497d6, #c8a8e9);
            color: white;
            padding: 16px 35px;
            font-size: 22px;
            font-weight: bold;
        }

        .container {
            width: 420px;
            margin: 60px auto;
            background: white;
            padding: 30px;
            border-radius: 18px;
            box-shadow: 0 8px 22px rgba(164, 124, 214, 0.15);
        }

        h2 {
            text-align: center;
            color: #6f4e8b;
            margin-bottom: 20px;
        }

        .icon {
            text-align: center;
            font-size: 40px;
            margin-bottom: 10px;
        }

        input {
            width: 100%;
            padding: 12px;
            margin: 8px 0 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
        }

        input:focus {
            border-color: #b497d6;
        }

        button {
            width: 100%;
            padding: 12px;
            background: #b497d6;
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            cursor: pointer;
            font-weight: bold;
        }

        button:hover {
            background: #9f7fc7;
        }

        .link {
            text-align: center;
            margin-top: 15px;
        }

        .link a {
            text-decoration: none;
            color: #8a63b8;
            font-weight: bold;
        }

        .link a:hover {
            text-decoration: underline;
        }

        .message {
            text-align: center;
            color: red;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>

<div class="navbar">
    📝 Lost and Found System
</div>

<div class="container">
    <div class="icon">👤</div>
    <h2>Create Account</h2>

    <%
        String error = request.getParameter("error");
        if (error != null) {
    %>
        <div class="message"><%= error %></div>
    <%
        }
    %>

    <form action="register" method="post">
        <input type="text" name="fullName" placeholder="Full Name" required>
        <input type="email" name="email" placeholder="Email" required>
        <input type="password" name="password" placeholder="Password" required>
        <input type="text" name="phone" placeholder="Phone Number">
        <button type="submit">Register</button>
    </form>

    <div class="link">
        Already have an account? <a href="login.jsp">Login here</a>
    </div>
</div>

</body>
</html>