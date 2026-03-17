package com.lostfound.controller;

import com.lostfound.dao.ItemDAO;
import com.lostfound.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/updateItemStatus")
public class UpdateItemStatusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User admin = (User) session.getAttribute("admin");

        if (admin == null) {
            response.sendRedirect(request.getContextPath() + "/admin/adminLogin.jsp?error=Please login first.");
            return;
        }

        int itemId = Integer.parseInt(request.getParameter("itemId"));
        String status = request.getParameter("status");

        ItemDAO itemDAO = new ItemDAO();
        boolean updated = itemDAO.updateItemStatus(itemId, status);

        if (updated) {
            response.sendRedirect(request.getContextPath() + "/adminViewItems?success=Item status updated successfully.");
        } else {
            response.sendRedirect(request.getContextPath() + "/adminViewItems?error=Failed to update item status.");
        }
    }
}