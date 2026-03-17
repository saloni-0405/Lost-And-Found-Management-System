<%@ page import="com.lostfound.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp?error=Please login first.");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Report Found Item</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f8;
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
        button:hover {
            background: #005fa3;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Report Found Item</h2>
    <form action="addItem" method="post">
        <input type="hidden" name="type" value="FOUND">

        <label>Item Name</label>
        <input type="text" name="itemName" required>

        <label>Description</label>
        <textarea name="description" required></textarea>

        <label>Category</label>
        <select name="category" required>
            <option value="">Select Category</option>
            <option value="Electronics">Electronics</option>
            <option value="ID Card">ID Card</option>
            <option value="Wallet">Wallet</option>
            <option value="Books">Books</option>
            <option value="Bag">Bag</option>
            <option value="Keys">Keys</option>
            <option value="Other">Other</option>
        </select>

        <label>Location</label>
        <input type="text" name="location" required>

        <label>Date Found</label>
        <input type="date" name="itemDate" required>

        <button type="submit">Submit Found Item</button>
    </form>
</div>
</body>
</html>