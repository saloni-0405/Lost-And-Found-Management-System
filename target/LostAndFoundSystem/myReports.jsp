<%@ page import="java.util.List" %>
<%@ page import="com.lostfound.model.Item" %>
<%@ page import="com.lostfound.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp?error=Please login first.");
        return;
    }

    List<Item> myItems = (List<Item>) request.getAttribute("myItems");
    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Reports</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f8;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 95%;
            margin: 30px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
        }
        .top-link {
            display: inline-block;
            margin-bottom: 15px;
            text-decoration: none;
            color: #0078d7;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        table, th, td {
            border: 1px solid #ccc;
        }
        th, td {
            padding: 12px;
            text-align: left;
        }
        th {
            background: #0078d7;
            color: white;
        }
        .no-data {
            color: red;
            font-weight: bold;
            margin-top: 20px;
        }
        .msg-success {
            color: green;
            margin-bottom: 10px;
        }
        .msg-error {
            color: red;
            margin-bottom: 10px;
        }
        .edit-btn, .delete-btn {
            text-decoration: none;
            color: white;
            padding: 6px 10px;
            border-radius: 4px;
            margin-right: 5px;
        }
        .edit-btn {
            background: #0078d7;
        }
        .delete-btn {
            background: red;
        }
    </style>
</head>
<body>
<div class="container">
    <a class="top-link" href="dashboard.jsp">← Back to Dashboard</a>
    <h2>My Reported Items</h2>
    <p>Welcome, <%= user.getFullName() %></p>

    <% if (success != null) { %>
        <div class="msg-success"><%= success %></div>
    <% } %>

    <% if (error != null) { %>
        <div class="msg-error"><%= error %></div>
    <% } %>

    <%
        if (myItems != null && !myItems.isEmpty()) {
    %>
    <table>
        <tr>
            <th>ID</th>
            <th>Item Name</th>
            <th>Description</th>
            <th>Category</th>
            <th>Type</th>
            <th>Location</th>
            <th>Date</th>
            <th>Status</th>
            <th>Action</th>
        </tr>

        <%
            for (Item item : myItems) {
        %>
        <tr>
            <td><%= item.getItemId() %></td>
            <td><%= item.getItemName() %></td>
            <td><%= item.getDescription() %></td>
            <td><%= item.getCategory() %></td>
            <td><%= item.getType() %></td>
            <td><%= item.getLocation() %></td>
            <td><%= item.getItemDate() %></td>
            <td><%= item.getStatus() %></td>
            <td>
                <a class="edit-btn" href="editItem?itemId=<%= item.getItemId() %>">Edit</a>
                <a class="delete-btn" href="deleteItem?itemId=<%= item.getItemId() %>" onclick="return confirm('Are you sure you want to delete this item?');">Delete</a>
            </td>
        </tr>
        <%
            }
        %>
    </table>
    <%
        } else {
    %>
        <div class="no-data">You have not reported any items yet.</div>
    <%
        }
    %>
</div>
</body>
</html>