package com.lostfound.controller;

import com.lostfound.dao.UserDAO;
import com.lostfound.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/viewUsers")   // ✅ IMPORTANT MAPPING
public class ViewUsersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Get session
        HttpSession session = request.getSession(false);

        // ✅ Check admin login
        User admin = (session != null) ? (User) session.getAttribute("admin") : null;

        if (admin == null) {
            response.sendRedirect(request.getContextPath() + "/admin/adminLogin.jsp?error=Please login first.");
            return;
        }

        // ✅ Fetch users from DB
        UserDAO userDAO = new UserDAO();
        List<User> userList = userDAO.getAllUsers();

        // ✅ Send data to JSP
        request.setAttribute("userList", userList);

        // ✅ Forward to JSP (IMPORTANT PATH)
        request.getRequestDispatcher("/admin/viewUsers.jsp").forward(request, response);
    }
}