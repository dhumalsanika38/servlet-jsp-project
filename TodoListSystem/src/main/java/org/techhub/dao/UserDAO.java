package org.techhub.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAO {

    // ✅ REGISTER USER
    public boolean registerUser(String name,
                                String email,
                                String password) {

        boolean status = false;

        try {

            Connection con =
                    DBConnection.getConnection();

            String query =
            "INSERT INTO users(name,email,password) VALUES(?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);

            int row = ps.executeUpdate();

            if(row > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // ✅ CHECK USER ALREADY EXISTS
    public boolean checkUserByEmail(String email) {

        boolean exists = false;

        try {

            Connection con =
                    DBConnection.getConnection();

            String query =
            "SELECT * FROM users WHERE email=?";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                exists = true;
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return exists;
    }

    // ✅ LOGIN USER
    public boolean loginUser(String email, String password) {

        boolean status = false;

        try {

            Connection con =
                    DBConnection.getConnection();

            String query =
            "SELECT * FROM users WHERE email=? AND password=?";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                status = true;
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}