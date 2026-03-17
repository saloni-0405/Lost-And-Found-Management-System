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

@WebServlet("/addItem")
public class AddItemServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first.");
            return;
        }

        String itemName = request.getParameter("itemName");
        String description = request.getParameter("description");
        String category = request.getParameter("category");
        String type = request.getParameter("type");
        String location = request.getParameter("location");
        String itemDate = request.getParameter("itemDate");

        String imagePath = "";
        String status = "OPEN";

        Item item = new Item(user.getUserId(), itemName, description, category, type, location, itemDate, imagePath, status);
        ItemDAO itemDAO = new ItemDAO();

        boolean success = itemDAO.addItem(item);

        if (success) {
            response.sendRedirect("dashboard.jsp?success=Item added successfully.");
        } else {
            response.sendRedirect("dashboard.jsp?error=Failed to add item.");
        }
    }
}