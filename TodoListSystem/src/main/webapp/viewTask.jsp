<%@ page import="java.util.List" %>
<%@ page import="org.techhub.model.Task" %>

<table border="1">

<tr>
    <th>ID</th>
    <th>Title</th>
    <th>Status</th>
    <th>Priority</th>
    <th>Action</th>
</tr>

<%
    List<Task> taskList = (List<Task>) request.getAttribute("taskList");

    if(taskList != null && !taskList.isEmpty()) {

        for(Task t : taskList) {
%>

<tr>
    <td><%= t.getId() %></td>
    <td><%= t.getTitle() %></td>
    <td><%= t.getStatus() %></td>
    <td><%= t.getPriority() %></td>

    <td>

        <!-- UPDATE BUTTON -->
        <a href="UpdateTaskServlet?id=<%= t.getId() %>">
            <button type="button">Update</button>
        </a>

        <!-- DELETE BUTTON -->
        <a href="DeleteTaskServlet?id=<%= t.getId() %>">
            <button type="button">Delete</button>
        </a>

    </td>

</tr>

<%
        }

    } else {
%>

<tr>
    <td colspan="5">No tasks found</td>
</tr>

<%
    }
%>

</table>