<%@ page import="java.util.List" %>
<%@ page import="com.lostfound.model.Claim" %>
<%@ page import="com.lostfound.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User admin = (User) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("adminLogin.jsp?error=Please login as admin.");
        return;
    }

    List<Claim> claimList = (List<Claim>) request.getAttribute("claimList");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Claims</title>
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
        button {
            padding: 8px 12px;
            border: none;
            color: white;
            cursor: pointer;
            margin-right: 5px;
        }
        .approve {
            background: green;
        }
        .reject {
            background: red;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Manage Claim Requests</h2>
    <p>Welcome, <%= admin.getFullName() %></p>

    <table>
        <tr>
            <th>Claim ID</th>
            <th>Item ID</th>
            <th>Claimant ID</th>
            <th>Claim Message</th>
            <th>Proof Details</th>
            <th>Status</th>
            <th>Action</th>
        </tr>

        <%
            if (claimList != null) {
                for (Claim claim : claimList) {
        %>
        <tr>
            <td><%= claim.getClaimId() %></td>
            <td><%= claim.getItemId() %></td>
            <td><%= claim.getClaimantId() %></td>
            <td><%= claim.getClaimMessage() %></td>
            <td><%= claim.getProofDetails() %></td>
            <td><%= claim.getStatus() %></td>
            <td>
                <% if ("PENDING".equals(claim.getStatus())) { %>
                    <form action="../manageClaims" method="post" style="display:inline;">
                        <input type="hidden" name="claimId" value="<%= claim.getClaimId() %>">
                        <input type="hidden" name="action" value="APPROVED">
                        <button class="approve" type="submit">Approve</button>
                    </form>

                    <form action="../manageClaims" method="post" style="display:inline;">
                        <input type="hidden" name="claimId" value="<%= claim.getClaimId() %>">
                        <input type="hidden" name="action" value="REJECTED">
                        <button class="reject" type="submit">Reject</button>
                    </form>
                <% } else { %>
                    Done
                <% } %>
            </td>
        </tr>
        <%
                }
            }
        %>
    </table>
</div>
</body>
</html>