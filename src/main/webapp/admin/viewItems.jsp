<%@ page import="java.util.List" %>
<%@ page import="com.lostfound.model.Item" %>
<%@ page import="com.lostfound.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User admin = (User) session.getAttribute("admin");

    if (admin == null) {
        response.sendRedirect(request.getContextPath() + "/admin/adminLogin.jsp?error=Please login first.");
        return;
    }

    List<Item> itemList = (List<Item>) request.getAttribute("itemList");
    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View All Items</title>

    <style>
        body {
            margin: 0;
            font-family: Arial;
            background: linear-gradient(135deg, #f6f0ff, #fff8fc);
        }

        .navbar {
            background: linear-gradient(90deg, #b497d6, #c8a8e9);
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logout {
            background: white;
            color: #6f4e8b;
            padding: 6px 12px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }

        .container {
            width: 95%;
            margin: 30px auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 0 12px rgba(0,0,0,0.1);
        }

        h2 {
            color: #6f4e8b;
        }

        .top-link {
            text-decoration: none;
            color: #8a63b8;
            font-weight: bold;
        }

        .msg-success {
            color: green;
            margin-bottom: 10px;
        }

        .msg-error {
            color: red;
            margin-bottom: 10px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            border-radius: 10px;
            overflow: hidden;
        }

        th {
            background: #b497d6;
            color: white;
            padding: 12px;
        }

        td {
            padding: 10px;
            text-align: center;
        }

        tr:nth-child(even) {
            background: #f9f6ff;
        }

        tr:hover {
            background: #eee3ff;
        }

        select, button {
            padding: 6px;
            margin-top: 4px;
        }

        button {
            background: #b497d6;
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 6px;
        }

        button:hover {
            background: #9f7fc7;
        }

        .no-data {
            color: red;
            font-weight: bold;
            margin-top: 20px;
        }
    </style>
</head>

<body>

<div class="navbar">
    <div>📦 Admin - View Items</div>
    <a class="logout" href="<%= request.getContextPath() %>/logout">Logout</a>
</div>

<div class="container">

    <a class="top-link" href="<%= request.getContextPath() %>/admin/adminDashboard.jsp">
        ← Back to Admin Dashboard
    </a>

    <h2>All Reported Items</h2>
    <p><b>Admin:</b> <%= admin.getFullName() %></p>

    <% if (success != null) { %>
        <div class="msg-success"><%= success %></div>
    <% } %>

    <% if (error != null) { %>
        <div class="msg-error"><%= error %></div>
    <% } %>

    <%
        if (itemList != null && !itemList.isEmpty()) {
    %>

    <table>
        <tr>
            <th>ID</th>
            <th>User</th>
            <th>Item</th>
            <th>Type</th>
            <th>Location</th>
            <th>Status</th>
            <th>Update</th>
        </tr>

        <%
            for (Item item : itemList) {
        %>
        <tr>
            <td><%= item.getItemId() %></td>
            <td><%= item.getUserId() %></td>
            <td><%= item.getItemName() %></td>
            <td><%= item.getType() %></td>
            <td><%= item.getLocation() %></td>
            <td><%= item.getStatus() %></td>
            <td>
                <form action="../updateItemStatus" method="post">
                    <input type="hidden" name="itemId" value="<%= item.getItemId() %>">

                    <select name="status">
                        <option value="OPEN" <%= "OPEN".equals(item.getStatus()) ? "selected" : "" %>>OPEN</option>
                        <option value="CLAIMED" <%= "CLAIMED".equals(item.getStatus()) ? "selected" : "" %>>CLAIMED</option>
                        <option value="RETURNED" <%= "RETURNED".equals(item.getStatus()) ? "selected" : "" %>>RETURNED</option>
                    </select>

                    <br><br>
                    <button type="submit">Update</button>
                </form>
            </td>
        </tr>
        <%
            }
        %>
    </table>

    <%
        } else {
    %>
        <div class="no-data">No items found.</div>
    <%
        }
    %>

</div>

</body>
</html>