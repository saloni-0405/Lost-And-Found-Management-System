package com.lostfound.controller;

import com.lostfound.dao.UserDAO;
import com.lostfound.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        User user = new User(fullName, email, password, "USER", phone);
        UserDAO userDAO = new UserDAO();

        boolean success = userDAO.registerUser(user);

        if (success) {
            response.sendRedirect("login.jsp?success=Registered successfully. Please login.");
        } else {
            response.sendRedirect("register.jsp?error=Registration failed. Try again.");
        }
    }
}