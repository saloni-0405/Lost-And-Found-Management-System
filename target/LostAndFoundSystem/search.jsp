<%@ page import="java.util.List" %>
<%@ page import="com.lostfound.model.Item" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    List<Item> itemList = (List<Item>) request.getAttribute("itemList");
    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search Items</title>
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
        input, select {
            padding: 10px;
            margin: 8px;
            width: 180px;
        }
        button {
            padding: 10px 20px;
            background: #0078d7;
            color: white;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background: #005fa3;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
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
            margin-top: 20px;
            color: red;
            font-weight: bold;
        }
        .top-link {
            display: inline-block;
            margin-bottom: 15px;
            text-decoration: none;
            color: #0078d7;
        }
        .msg-success {
            color: green;
            margin-top: 10px;
        }
        .msg-error {
            color: red;
            margin-top: 10px;
        }
        .claim-link {
            text-decoration: none;
            color: white;
            background: green;
            padding: 6px 10px;
            border-radius: 4px;
        }
    </style>
</head>
<body>
<div class="container">
    <a class="top-link" href="dashboard.jsp">← Back to Dashboard</a>
    <h2>Search Lost and Found Items</h2>

    <% if (success != null) { %>
        <div class="msg-success"><%= success %></div>
    <% } %>

    <% if (error != null) { %>
        <div class="msg-error"><%= error %></div>
    <% } %>

    <form action="searchItems" method="get">
        <input type="text" name="keyword" placeholder="Search by item name">

        <select name="category">
            <option value="">All Categories</option>
            <option value="Electronics">Electronics</option>
            <option value="ID Card">ID Card</option>
            <option value="Wallet">Wallet</option>
            <option value="Books">Books</option>
            <option value="Bag">Bag</option>
            <option value="Keys">Keys</option>
            <option value="Other">Other</option>
        </select>

        <input type="text" name="location" placeholder="Search by location">

        <select name="type">
            <option value="">All Types</option>
            <option value="LOST">Lost</option>
            <option value="FOUND">Found</option>
        </select>

        <button type="submit">Search</button>
    </form>

    <%
        if (itemList != null && !itemList.isEmpty()) {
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
                for (Item item : itemList) {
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
                    <% if ("FOUND".equals(item.getType())) { %>
                        <a class="claim-link" href="claimRequest.jsp?itemId=<%= item.getItemId() %>">Claim</a>
                    <% } else { %>
                        -
                    <% } %>
                </td>
            </tr>
            <%
                }
            %>
        </table>
    <%
        } else if (itemList != null) {
    %>
        <div class="no-data">No items found.</div>
    <%
        }
    %>
</div>
</body>
</html>