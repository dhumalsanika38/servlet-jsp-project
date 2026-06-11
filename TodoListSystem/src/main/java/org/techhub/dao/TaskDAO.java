package org.techhub.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import org.techhub.model.Task;

public class TaskDAO {

    Connection con;

    // DATABASE CONNECTION
    public TaskDAO() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/todoapp",
                    "root",
                    "Sanika@20"
            );

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ADD TASK
    public boolean addTask(String title, String status, String priority) {

        try {
            String sql = "insert into tasks(title,status,priority) values(?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, title);
            ps.setString(2, status);
            ps.setString(3, priority);

            int value = ps.executeUpdate();
            return value > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // GET ALL TASKS
    public List<Task> getAllTasks() {

        List<Task> list = new ArrayList<>();

        try {
            String sql = "select * from tasks";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Task t = new Task();

                t.setId(rs.getInt("id"));
                t.setTitle(rs.getString("title"));
                t.setStatus(rs.getString("status"));
                t.setPriority(rs.getString("priority"));

                list.add(t);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // UPDATE TASK (NEW METHOD)
    public boolean updateTask(Task t) {

        try {
            String sql = "update tasks set title=?, status=?, priority=? where id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, t.getTitle());
            ps.setString(2, t.getStatus());
            ps.setString(3, t.getPriority());
            ps.setInt(4, t.getId());

            int value = ps.executeUpdate();
            return value > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // DELETE TASK (NEW METHOD)
    public boolean deleteTask(int id) {

        try {
            String sql = "delete from tasks where id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            int value = ps.executeUpdate();
            return value > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // TOTAL TASKS
    public int getTotalTasks() {

        try {
            String sql = "select count(*) from tasks";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            rs.next();
            return rs.getInt(1);

        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    // COMPLETED TASKS
    public int getCompletedTasks() {

        try {
            String sql = "select count(*) from tasks where status='Completed'";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            rs.next();
            return rs.getInt(1);

        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    // PENDING TASKS
    public int getPendingTasks() {

        try {
            String sql = "select count(*) from tasks where status='Pending'";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            rs.next();
            return rs.getInt(1);

        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    // HIGH PRIORITY TASKS
    public int getHighPriorityTasks() {

        try {
            String sql = "select count(*) from tasks where priority='High'";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            rs.next();
            return rs.getInt(1);

        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }
}