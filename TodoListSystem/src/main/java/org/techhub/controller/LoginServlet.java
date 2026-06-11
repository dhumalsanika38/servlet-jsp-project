package org.techhub.controller;

import java.io.IOException;
import org.techhub.dao.UserDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // STEP 1: form data get
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        // STEP 2: DAO object create
        UserDAO dao = new UserDAO();

        // STEP 3: DB check call
        boolean isValid = dao.loginUser(email, password);

        // STEP 4: condition check
        if(isValid) {

        	HttpSession session = req.getSession();
        	session.setAttribute("user", email);
        	resp.sendRedirect("dashboard.jsp");       } else {

            req.setAttribute("msg", "Invalid Email or Password!");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        }
    }
}