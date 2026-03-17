<%@ page import="com.lostfound.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp?error=Please login first.");
        return;
    }

    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard - Lost and Found</title>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #f6f0ff, #fff8fc);
            color: #333;
        }

        .navbar {
            background: linear-gradient(90deg, #b497d6, #c8a8e9);
            color: white;
            padding: 16px 35px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
        }

        .navbar .title {
            font-size: 24px;
            font-weight: bold;
        }

        .navbar .logout-btn {
            text-decoration: none;
            background: white;
            color: #8a63b8;
            padding: 10px 16px;
            border-radius: 8px;
            font-weight: bold;
            transition: 0.3s ease;
        }

        .navbar .logout-btn:hover {
            background: #f3e9ff;
        }

        .container {
            width: 90%;
            max-width: 1100px;
            margin: 40px auto;
        }

        .welcome-box {
            background: white;
            padding: 30px;
            border-radius: 18px;
            box-shadow: 0 8px 22px rgba(164, 124, 214, 0.14);
            margin-bottom: 25px;
        }

        .welcome-box h1 {
            margin-top: 0;
            color: #6f4e8b;
        }

        .welcome-box p {
            font-size: 17px;
            color: #5d5663;
            line-height: 1.7;
        }

        .message-success {
            background: #edf9f0;
            color: #1f7a36;
            padding: 12px 15px;
            border-radius: 8px;
            margin-top: 15px;
        }

        .message-error {
            background: #fff0f0;
            color: #c0392b;
            padding: 12px 15px;
            border-radius: 8px;
            margin-top: 15px;
        }

        .card-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 22px;
        }

        .card {
            background: white;
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 6px 18px rgba(164, 124, 214, 0.12);
            transition: transform 0.2s ease;
        }

        .card:hover {
            transform: translateY(-4px);
        }

        .card .icon {
            font-size: 34px;
            margin-bottom: 12px;
            display: block;
        }

        .card h3 {
            margin: 0 0 10px;
            color: #8a63b8;
        }

        .card p {
            color: #5a5560;
            line-height: 1.6;
            min-height: 72px;
        }

        .card a {
            display: inline-block;
            margin-top: 10px;
            text-decoration: none;
            background: #b497d6;
            color: white;
            padding: 10px 16px;
            border-radius: 8px;
            font-weight: bold;
        }

        .card a:hover {
            background: #9f7fc7;
        }

        .footer {
            text-align: center;
            margin-top: 40px;
            padding: 18px;
            background: linear-gradient(90deg, #b497d6, #c8a8e9);
            color: white;
        }

        @media (max-width: 900px) {
            .card-grid {
                grid-template-columns: 1fr;
            }

            .navbar {
                flex-direction: column;
                gap: 12px;
                text-align: center;
            }
        }
    </style>
</head>
<body>

<div class="navbar">
    <div class="title">🏠 Lost and Found Dashboard</div>
    <a class="logout-btn" href="logout">Logout</a>
</div>

<div class="container">
    <div class="welcome-box">
        <h1>Welcome, <%= user.getFullName() %> 👋</h1>
        <p>
            You are now logged in to the Lost and Found Management System.
            From here, you can report lost items, report found items, search available records,
            and view the reports you have already submitted.
        </p>

        <% if (success != null) { %>
            <div class="message-success"><%= success %></div>
        <% } %>

        <% if (error != null) { %>
            <div class="message-error"><%= error %></div>
        <% } %>
    </div>

    <div class="card-grid">
        <div class="card">
            <span class="icon">😟</span>
            <h3>Report Lost Item</h3>
            <p>Submit details about an item you lost, including location, date, category, and description.</p>
            <a href="addLostItem.jsp">Open</a>
        </div>

        <div class="card">
            <span class="icon">😊</span>
            <h3>Report Found Item</h3>
            <p>Found something on campus? Add the item details so the rightful owner can claim it.</p>
            <a href="addFoundItem.jsp">Open</a>
        </div>

        <div class="card">
            <span class="icon">🔎</span>
            <h3>Search Items</h3>
            <p>Search the available lost and found records by item name, category, location, or type.</p>
            <a href="search.jsp">Open</a>
        </div>

        <div class="card">
            <span class="icon">📄</span>
            <h3>My Reports</h3>
            <p>View the items you have already reported and manage or edit your submitted records.</p>
            <a href="myReports">Open</a>
        </div>

        <div class="card">
            <span class="icon">📝</span>
            <h3>Claim Requests</h3>
            <p>Submit a claim when you find an item that belongs to you and provide proof details.</p>
            <a href="search.jsp">Open</a>
        </div>

        <div class="card">
            <span class="icon">💡</span>
            <h3>Quick Access</h3>
            <p>Use the dashboard as your main control panel to navigate quickly across the project features.</p>
            <a href="index.jsp">Home</a>
        </div>
    </div>
</div>

<div class="footer">
    © 2026 Lost and Found Management System by SP (Saloni Paygude)
</div>

</body>
</html>