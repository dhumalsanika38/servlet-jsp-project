<%@ page language="java" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>

<style>

body{
    font-family: Arial;
    background:#f0f2f5;
}

.container{
    width:350px;
    margin:100px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0px 0px 10px gray;
}

h2{
    text-align:center;
}

input{
    width:100%;
    padding:10px;
    margin-top:15px;
}

button{
    width:100%;
    padding:10px;
    margin-top:20px;
    background:blue;
    color:white;
    border:none;
    cursor:pointer;
}

.msg{
    color:green;
    text-align:center;
}

.error{
    color:red;
    text-align:center;
}

</style>

</head>

<body>

<div class="container">

<h2>Login Form</h2>

<!-- MESSAGE -->

<%
String msg = (String)request.getAttribute("msg");

if(msg != null){
%>

<h3 class="msg"><%= msg %></h3>

<%
}
%>

<form action="LoginServlet" method="post">

<input type="text"
name="email"
placeholder="Enter email" autocomplete="off"
required>

<input type="password"
name="password"
placeholder="Enter Password" autocomplete="off"
required>

<button type="submit">Login</button>

</form>

</div>

</body>
</html>