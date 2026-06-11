package org.techhub.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.techhub.dao.TaskDAO;
import org.techhub.model.Task;

@WebServlet("/UpdateTaskServlet")
public class UpdateTaskServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        String title = request.getParameter("title");

        String status = request.getParameter("status");

        String priority = request.getParameter("priority");

        Task t = new Task();

        t.setId(id);
        t.setTitle(title);
        t.setStatus(status);
        t.setPriority(priority);

        TaskDAO dao = new TaskDAO();

        boolean result = dao.updateTask(t);

        if(result) {

            response.sendRedirect("viewTask");

        } else {

            response.getWriter().println("Update Failed");
        }
    }
}