<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<%
String user = (String)session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<style>

/* RESET */
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial;
}

/* LAYOUT */
body{
    background:#f1f5f9;
}

/* SIDEBAR */
.sidebar{
    position:fixed;
    left:0;
    top:0;
    width:250px;
    height:100%;
    background:#1e293b;
    color:white;
    padding:20px;
}

.sidebar h2{
    margin-bottom:30px;
}

.sidebar a{
    display:block;
    color:white;
    text-decoration:none;
    padding:12px;
    margin:10px 0;
    border-radius:6px;
    transition:0.3s;
}

.sidebar a:hover{
    background:#334155;
}

/* MAIN */
.main{
    margin-left:270px;
    padding:20px;
}

.topbar{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:20px;
}

.topbar h1{
    color:#1e293b;
}

.user{
    background:#2563eb;
    color:white;
    padding:10px 15px;
    border-radius:20px;
}

/* CARDS */
.cards{
    display:grid;
    grid-template-columns:repeat(auto-fit, minmax(200px,1fr));
    gap:20px;
}

.card{
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.1);
    text-align:center;
}

.card h3{
    margin-bottom:10px;
    color:#475569;
}

.card p{
    font-size:22px;
    font-weight:bold;
}

/* COLORS */
.total{ color:#2563eb; }
.completed{ color:#16a34a; }
.pending{ color:#f59e0b; }
.high{ color:#dc2626; }

</style>

</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">

    <h2>TODO APP</h2>

    <p>Welcome</p>
    <p><b><%= user %></b></p>

    <a href="DashboardServlet">Dashboard</a>
    <a href="addTask.jsp">Add Task</a>
    <a href="viewTask">View Tasks</a>
    <a href="logout">Logout</a>

</div>

<!-- MAIN -->
<div class="main">

    <!-- TOP BAR -->
    <div class="topbar">
        <h1>Dashboard</h1>
        <div class="user">Logged In</div>
    </div>

    <!-- CARDS -->
    <div class="cards">

        <div class="card">
            <h3>Total Tasks</h3>
           <p class="total"><%= request.getAttribute("total") %></p>
        </div>

        <div class="card">
            <h3>Completed</h3>
            <p class="completed"><%= request.getAttribute("completed") %></p>
        </div>

        <div class="card">
            <h3>High Priority</h3>
            <p class="high"><%= request.getAttribute("high") %></p>
        </div>

    </div>

</div>

</body>
</html>