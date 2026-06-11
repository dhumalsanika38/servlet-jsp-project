<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>

<style>

/* RESET */
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:#f2f2f2;
}

/* SUCCESS MESSAGE TOP CENTER */
.message-box{
    position: fixed;
    top: 20px;
    left: 50%;
    transform: translateX(-50%);
    background: #28a745;
    color: white;
    padding: 12px 20px;
    border-radius: 8px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    z-index: 1000;
    font-weight: bold;
}

/* CONTAINER */
.container{
    width:400px;
    background:white;
    padding:40px;
    border-radius:15px;
    box-shadow:0 8px 20px rgba(0,0,0,0.2);
}

.container h2{
    text-align:center;
    margin-bottom:30px;
    color:#333;
}

.input-group{
    margin-bottom:20px;
}

.input-group label{
    display:block;
    margin-bottom:8px;
    color:#555;
    font-weight:bold;
}

.input-group input{
    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:8px;
    outline:none;
    transition:0.3s;
}

.input-group input:focus{
    border-color:#4facfe;
    box-shadow:0 0 5px rgba(79,172,254,0.5);
}

.btn{
    width:100%;
    padding:12px;
    border:none;
    background:#4facfe;
    color:white;
    font-size:16px;
    border-radius:8px;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    background:#00c6fb;
}

.login-link{
    text-align:center;
    margin-top:20px;
}

.login-link a{
    text-decoration:none;
    color:#4facfe;
    font-weight:bold;
}

.login-link a:hover{
    text-decoration:underline;
}

/* ERROR (optional use) */
.error{
    color:red;
    text-align:center;
    margin-bottom:15px;
}

</style>

<script>

function validateForm(){

    let name =
        document.forms["regForm"]["name"].value;

    let email =
        document.forms["regForm"]["email"].value;

    let password =
        document.forms["regForm"]["password"].value;

    if(name==""){
        alert("Name is required");
        return false;
    }

    if(email==""){
        alert("Email is required");
        return false;
    }

    if(password.length < 6){
        alert("Password must be at least 6 characters");
        return false;
    }

    return true;
}

</script>

</head>

<body>

<!-- SUCCESS MESSAGE (TOP CENTER) -->
<%
String msg = (String)request.getAttribute("msg");

if(msg != null){
%>

<div class="message-box">
    <%= msg %>
</div>

<%
}
%>

<div class="container">

    <h2>User Registration</h2>

    <form name="regForm"
          action="register"
          method="post"
          onsubmit="return validateForm()">

        <div class="input-group">

            <label>Full Name</label>

            <input type="text"
                   name="name"
                   placeholder="Enter your full name" autocomplete="off">

        </div>

        <div class="input-group">

            <label>Email</label>

            <input type="email"
                   name="email"
                   placeholder="Enter your email" autocomplete="off">

        </div>

        <div class="input-group">

            <label>Password</label>

            <input type="password"
                   name="password"
                   placeholder="Enter password">

        </div>

        <button type="submit" class="btn">
            Register
        </button>

    </form>

    <div class="login-link">

        Already have an account?

        <a href="login.jsp">
            Login
        </a>

    </div>

</div>

<!-- OPTIONAL: auto hide message -->
<script>
setTimeout(() => {
    let msg = document.querySelector(".message-box");
    if(msg){
        msg.style.display = "none";
    }
}, 3000);
</script>

</body>
</html>