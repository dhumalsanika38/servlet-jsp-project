package org.techhub.controller;

import java.io.IOException;

import org.techhub.dao.TaskDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            // DAO OBJECT
            TaskDAO dao = new TaskDAO();

            // GET COUNTS
            int total = dao.getTotalTasks();

            int completed = dao.getCompletedTasks();

            int high = dao.getHighPriorityTasks();

            // SEND DATA TO JSP
            req.setAttribute("total", total);

            req.setAttribute("completed", completed);

            req.setAttribute("high", high);

            // OPEN DASHBOARD
            req.getRequestDispatcher("dashboard.jsp")
                    .forward(req, resp);

        }
        catch (Exception e) {

            e.printStackTrace();
        }
    }
}