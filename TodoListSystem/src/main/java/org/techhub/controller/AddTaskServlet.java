package org.techhub.controller;

import java.io.IOException;

import org.techhub.dao.TaskDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/addTask")
public class AddTaskServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String title = req.getParameter("title");
        String status = req.getParameter("status");
        String priority = req.getParameter("priority");

        try {
        	TaskDAO dao = new TaskDAO();
        	dao.addTask(title, status, priority);
            resp.sendRedirect("DashboardServlet");

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}