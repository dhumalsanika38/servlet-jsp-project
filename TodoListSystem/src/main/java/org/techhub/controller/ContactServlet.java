package org.techhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import org.techhub.dao.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/contact")
public class ContactServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String message = request.getParameter("message");

        try {

            Connection con = DBConnection.getConnection();

            String query =
                    "INSERT INTO contact(name,email,message) VALUES(?,?,?)";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, message);

            int i = ps.executeUpdate();

            if (i > 0) {

                response.sendRedirect("contact.jsp?success=yes");

            } else {

                response.getWriter().println("Message failed");

            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}