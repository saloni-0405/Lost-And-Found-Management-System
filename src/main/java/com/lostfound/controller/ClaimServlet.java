package com.lostfound.controller;

import com.lostfound.dao.ClaimDAO;
import com.lostfound.model.Claim;
import com.lostfound.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/claimItem")
public class ClaimServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first.");
            return;
        }

        int itemId = Integer.parseInt(request.getParameter("itemId"));
        String claimMessage = request.getParameter("claimMessage");
        String proofDetails = request.getParameter("proofDetails");

        Claim claim = new Claim(itemId, user.getUserId(), claimMessage, proofDetails, "PENDING");
        ClaimDAO claimDAO = new ClaimDAO();

        boolean success = claimDAO.addClaim(claim);

        if (success) {
            response.sendRedirect("search.jsp?success=Claim request submitted successfully.");
        } else {
            response.sendRedirect("search.jsp?error=Failed to submit claim request.");
        }
    }
}