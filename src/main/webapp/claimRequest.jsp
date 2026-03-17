<%@ page import="com.lostfound.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp?error=Please login first.");
        return;
    }

    String itemId = request.getParameter("itemId");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Claim Item</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f8;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 500px;
            margin: 50px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
        }
        input, textarea {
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
        .back-link {
            text-decoration: none;
            color: #0078d7;
        }
    </style>
</head>
<body>
<div class="container">
    <a class="back-link" href="search.jsp">← Back to Search</a>
    <h2>Claim Found Item</h2>

    <form action="claimItem" method="post">
        <input type="hidden" name="itemId" value="<%= itemId %>">

        <label>Claim Message</label>
        <textarea name="claimMessage" placeholder="Explain why this item belongs to you" required></textarea>

        <label>Proof Details</label>
        <textarea name="proofDetails" placeholder="Mention identifying details like color, brand, contents, marks, etc." required></textarea>

        <button type="submit">Submit Claim Request</button>
    </form>
</div>
</body>
</html>