package org.techhub.controller;

import java.io.IOException;

import org.techhub.dao.UserDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        System.out.println("Servlet HIT");

        // Form Data Get
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        // DAO Object
        UserDAO dao = new UserDAO();

        // ✅ STEP 1: CHECK USER ALREADY EXISTS
        boolean isExists = dao.checkUserByEmail(email);

        if(isExists) {

            // Already Registered
            req.setAttribute("msg", "Already Registered!");

            req.getRequestDispatcher("register.jsp")
               .forward(req, resp);

        } else {

            // STEP 2: REGISTER USER
            boolean result = dao.registerUser(name, email, password);

            if(result) {

                req.setAttribute("msg",
                    "Registration Successfully Done!");

            } else {

                req.setAttribute("msg",
                    "Registration Failed!");
            }

            req.getRequestDispatcher("register.jsp")
               .forward(req, resp);
        }
    }
}