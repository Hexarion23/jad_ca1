package com.silvercare.servlets;

import com.silvercare.dao.ApplicationDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("RegisterServlet: POST request received"); 

        String fullName = request.getParameter("full_name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        System.out.println("Full Name: " + fullName);
        System.out.println("Email: " + email);
        System.out.println("Phone: " + phone);
        System.out.println("Address: " + address);

        if (fullName == null || fullName.isEmpty() || email == null || !email.contains("@") || password == null
                || password.length() < 6) {

            request.setAttribute("message", "Please fill in all required fields correctly.");
            request.setAttribute("messageType", "error");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        ApplicationDao dao = new ApplicationDao();
        if (dao.isEmailRegistered(email)) {
            request.setAttribute("message", "Email already registered. Please use a different email or login.");
            request.setAttribute("messageType", "error");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        String passwordHash = Integer.toHexString(password.hashCode());

        boolean success = dao.registerUser(fullName, email, passwordHash, phone, address);
        if (success) {
            request.setAttribute("message", "Registration successful! Redirecting to login...");
            request.setAttribute("messageType", "success");
            response.setHeader("Refresh", "2;URL=login.jsp");
        } else {
            request.setAttribute("message", "Registration failed. Please try again.");
            request.setAttribute("messageType", "error");
        }
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }
}
