package org.techhub.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // session मिळवा
        HttpSession session = req.getSession(false);

        // session असेल तर invalidate करा
        if (session != null) {
            session.invalidate();
        }

        // login page ला redirect करा
        resp.sendRedirect("Home.jsp");
    }
}