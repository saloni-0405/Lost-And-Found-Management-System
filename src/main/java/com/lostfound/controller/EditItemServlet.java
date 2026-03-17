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

@WebServlet("/editItem")
public class EditItemServlet extends HttpServlet {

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

        request.setAttribute("item", item);
        request.getRequestDispatcher("editItem.jsp").forward(request, response);
    }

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
        String itemName = request.getParameter("itemName");
        String description = request.getParameter("description");
        String category = request.getParameter("category");
        String location = request.getParameter("location");
        String itemDate = request.getParameter("itemDate");

        ItemDAO itemDAO = new ItemDAO();
        Item oldItem = itemDAO.getItemById(itemId);

        if (oldItem == null || oldItem.getUserId() != user.getUserId()) {
            response.sendRedirect("myReports?error=Unauthorized access.");
            return;
        }

        Item item = new Item();
        item.setItemId(itemId);
        item.setItemName(itemName);
        item.setDescription(description);
        item.setCategory(category);
        item.setLocation(location);
        item.setItemDate(itemDate);

        boolean success = itemDAO.updateItem(item);

        if (success) {
            response.sendRedirect("myReports?success=Item updated successfully.");
        } else {
            response.sendRedirect("myReports?error=Failed to update item.");
        }
    }
}