package org.techhub.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    static Connection con;

    public static Connection getConnection() {

        try {

            // Driver Load
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Database Connection
            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/todoapp",
                    "root",
                    "Sanika@20");

        } catch (Exception e) {

            e.printStackTrace();
        }

        return con;
    }
}