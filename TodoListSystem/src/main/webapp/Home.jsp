<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Todo Management System</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

body{
    background:#f1f5f9;
}

/* Navbar */

.navbar{
    width:100%;
    background:#1e293b;
    padding:15px 40px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.logo{
    color:white;
    font-size:28px;
    font-weight:bold;
}

.menu{
    list-style:none;
    display:flex;
    gap:20px;
}

.menu li{
    display:inline-block;
}

.menu li a{
    color:white;
    text-decoration:none;
    font-size:18px;
    padding:10px 15px;
    border-radius:5px;
    transition:0.3s;
}

.menu li a:hover{
    background:#334155;
}

/* Hero Section */

.hero{
    height:90vh;
    display:flex;
    justify-content:center;
    align-items:center;
    flex-direction:column;
    text-align:center;
    background:linear-gradient(
            rgba(30,41,59,0.8),
            rgba(30,41,59,0.8)
    ),
    url('https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?q=80&w=1200&auto=format&fit=crop');
    background-size:cover;
    background-position:center;
    color:white;
}

.hero h1{
    font-size:55px;
    margin-bottom:20px;
}

.hero p{
    font-size:22px;
    width:70%;
    margin-bottom:30px;
}

.btns{
    display:flex;
    gap:20px;
}

.btn{
    padding:14px 28px;
    background:#2563eb;
    color:white;
    text-decoration:none;
    border-radius:8px;
    font-size:18px;
    transition:0.3s;
}

.btn:hover{
    background:#1d4ed8;
}

.btn-secondary{
    background:#16a34a;
}

.btn-secondary:hover{
    background:#15803d;
}

/* Features */

.features{
    padding:60px 40px;
}

.features h2{
    text-align:center;
    margin-bottom:40px;
    color:#1e293b;
    font-size:40px;
}

.feature-boxes{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:25px;
}

.box{
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.1);
    text-align:center;
}

.box h3{
    margin-bottom:15px;
    color:#2563eb;
}

.box p{
    color:#475569;
    line-height:1.6;
}

/* Footer */

.footer{
    background:#1e293b;
    color:white;
    text-align:center;
    padding:80px;
    margin-top:50px;
}

</style>

</head>

<body>

<!-- Navbar -->

<div class="navbar">

    <div class="logo">
        TODO APP
    </div>

    <ul class="menu">

        <li><a href="register.jsp">
            Register
        </a></li>
        
         <li><a href="login.jsp">
            Login
        </a></li>
        

        <li><a href="about.html">
            About
        </a></li>

        <li><a href="contact.jsp">
            Contact
        </a></li>

    </ul>

</div>

<!-- Hero Section -->

<div class="hero">

    <h1>
        Advanced TodoList Management System
    </h1>

    <p>
        Manage your daily tasks efficiently with priorities,
        deadlines, tracking, and smart dashboards.
    </p>

    <div class="btns">

        <a href="login.jsp" class="btn">
            Get Started
        </a>

        <a href="register.jsp"
           class="btn btn-secondary">

            Create Account

        </a>

    </div>

</div>

<!-- Features Section -->

<div class="features">

    <h2>Project Features</h2>

    <div class="feature-boxes">

        <div class="box">

            <h3>Task Management</h3>

            <p>
                Add, update, delete and organize tasks easily.
            </p>

        </div>

        <div class="box">

            <h3>Priority Management</h3>

            <p>
                Set High, Medium and Low priorities for tasks.
            </p>

        </div>

        <div class="box">

            <h3>Status Tracking</h3>

            <p>
                Track Pending, In Progress and Completed tasks.
            </p>

        </div>

        <div class="box">

            <h3>Dashboard Analytics</h3>

            <p>
                View total tasks, completed tasks and pending tasks.
            </p>

        </div>

    </div>

</div>

<!-- Footer -->

<div class="footer">

    <p>
        © 2026 Todo Management System | Developed Using JSP, Servlet & MySQL
    </p>

</div>

</body>
</html>