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
import java.util.List;

@WebServlet("/manageClaims")
public class ManageClaimsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User admin = (User) session.getAttribute("admin");

        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            response.sendRedirect("admin/adminLogin.jsp?error=Please login as admin.");
            return;
        }

        ClaimDAO claimDAO = new ClaimDAO();
        List<Claim> claimList = claimDAO.getAllClaims();

        request.setAttribute("claimList", claimList);
        request.getRequestDispatcher("admin/manageClaims.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User admin = (User) session.getAttribute("admin");

        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            response.sendRedirect("admin/adminLogin.jsp?error=Please login as admin.");
            return;
        }

        int claimId = Integer.parseInt(request.getParameter("claimId"));
        String action = request.getParameter("action");

        ClaimDAO claimDAO = new ClaimDAO();
        boolean success = claimDAO.updateClaimStatus(claimId, action);

        if (success) {
            response.sendRedirect("manageClaims");
        } else {
            response.sendRedirect("manageClaims");
        }
    }
}