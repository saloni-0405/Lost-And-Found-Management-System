package com.lostfound.controller;

import com.lostfound.dao.ItemDAO;
import com.lostfound.model.Item;
import com.lostfound.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/deleteItem")
public class DeleteItemServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first.");
            return;
        }

        int itemId = Integer.parseInt(request.getParameter("itemId"));

        ItemDAO itemDAO = new ItemDAO();
        Item item = itemDAO.getItemById(itemId);

        if (item == null || item.getUserId() != user.getUserId()) {
            response.sendRedirect("myReports?error=Unauthorized access.");
            return;
        }

        boolean success = itemDAO.deleteItem(itemId);

        if (success) {
            response.sendRedirect("myReports?success=Item deleted successfully.");
        } else {
            response.sendRedirect("myReports?error=Failed to delete item.");
        }
    }
}