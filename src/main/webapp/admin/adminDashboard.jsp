<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>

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
            padding: 30px;
            text-align: center;
        }

        h1 {
            color: #6f4e8b;
        }

        .cards {
            display: flex;
            justify-content: center;
            gap: 25px;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        .card {
            width: 220px;
            padding: 25px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            text-align: center;
        }

        .card h3 {
            margin-bottom: 10px;
            color: #6f4e8b;
        }

        .btn {
            display: inline-block;
            margin-top: 10px;
            padding: 10px 15px;
            background: #b497d6;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }

        .btn:hover {
            background: #9f7fc7;
        }
    </style>
</head>

<body>

<div class="navbar">
    🛡️ Admin Dashboard - Lost & Found
</div>

<div class="container">
    <h1>Welcome Admin 👋</h1>
    <p>Manage items, claims, and users from here</p>

    <div class="cards">

        <div class="card">
            <h3>📦 View Items</h3>
            <p>See all lost & found items</p>
            <a class="btn" href="<%= request.getContextPath() %>/adminViewItems">Open</a>
        </div>

        <div class="card">
            <h3>📩 Manage Claims</h3>
            <p>Approve or reject claims</p>
            <a class="btn" href="manageClaims.jsp">Open</a>
        </div>

        <div class="card">
            <h3>👥 Users</h3>
            <p>View registered users</p>
            <a class="btn" href="#">Coming Soon</a>
        </div>

    </div>
</div>

</body>
</html>