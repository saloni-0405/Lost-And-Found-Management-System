<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login</title>
    <style>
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
            width: 380px;
            margin: 80px auto;
            background: white;
            padding: 30px;
            border-radius: 18px;
            box-shadow: 0 8px 22px rgba(164, 124, 214, 0.15);
            text-align: center;
        }

        h2 {
            color: #6f4e8b;
            margin-bottom: 15px;
        }

        .icon {
            font-size: 45px;
            margin-bottom: 10px;
        }

        input {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ddd;
            border-radius: 8px;
            outline: none;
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
            font-weight: bold;
            cursor: pointer;
            font-size: 15px;
        }

        button:hover {
            background: #9f7fc7;
        }

        .message {
            color: red;
            margin-bottom: 10px;
        }

        .back-link {
            margin-top: 15px;
            display: block;
            text-decoration: none;
            color: #8a63b8;
            font-size: 14px;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="navbar">
    🛡️ Admin Panel - Lost and Found
</div>

<div class="container">
    <div class="icon">🛡️</div>
    <h2>Admin Login</h2>

    <%
        String error = request.getParameter("error");
        if (error != null) {
    %>
        <div class="message"><%= error %></div>
    <%
        }
    %>

    <form action="<%= request.getContextPath() %>/adminLogin" method="post">
        <input type="email" name="email" placeholder="Admin Email" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Login</button>
    </form>

    <a class="back-link" href="<%= request.getContextPath() %>/index.jsp">← Back to Home</a>
</div>

</body>
</html>