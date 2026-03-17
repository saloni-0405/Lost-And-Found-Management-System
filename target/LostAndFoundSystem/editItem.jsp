<%@ page import="com.lostfound.model.Item" %>
<%@ page import="com.lostfound.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp?error=Please login first.");
        return;
    }

    Item item = (Item) request.getAttribute("item");
    if (item == null) {
        response.sendRedirect("myReports?error=Item not found.");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Item</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f8;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 500px;
            margin: 40px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
        }
        input, textarea, select {
            width: 100%;
            padding: 10px;
            margin-top: 8px;
            margin-bottom: 15px;
            box-sizing: border-box;
        }
        button {
            padding: 10px 20px;
            background: #0078d7;
            color: white;
            border: none;
            cursor: pointer;
        }
        .back-link {
            text-decoration: none;
            color: #0078d7;
        }
    </style>
</head>
<body>
<div class="container">
    <a class="back-link" href="myReports">← Back to My Reports</a>
    <h2>Edit Reported Item</h2>

    <form action="editItem" method="post">
        <input type="hidden" name="itemId" value="<%= item.getItemId() %>">

        <label>Item Name</label>
        <input type="text" name="itemName" value="<%= item.getItemName() %>" required>

        <label>Description</label>
        <textarea name="description" required><%= item.getDescription() %></textarea>

        <label>Category</label>
        <select name="category" required>
            <option value="Electronics" <%= "Electronics".equals(item.getCategory()) ? "selected" : "" %>>Electronics</option>
            <option value="ID Card" <%= "ID Card".equals(item.getCategory()) ? "selected" : "" %>>ID Card</option>
            <option value="Wallet" <%= "Wallet".equals(item.getCategory()) ? "selected" : "" %>>Wallet</option>
            <option value="Books" <%= "Books".equals(item.getCategory()) ? "selected" : "" %>>Books</option>
            <option value="Bag" <%= "Bag".equals(item.getCategory()) ? "selected" : "" %>>Bag</option>
            <option value="Keys" <%= "Keys".equals(item.getCategory()) ? "selected" : "" %>>Keys</option>
            <option value="Other" <%= "Other".equals(item.getCategory()) ? "selected" : "" %>>Other</option>
        </select>

        <label>Location</label>
        <input type="text" name="location" value="<%= item.getLocation() %>" required>

        <label>Date</label>
        <input type="date" name="itemDate" value="<%= item.getItemDate() %>" required>

        <button type="submit">Update Item</button>
    </form>
</div>
</body>
</html>