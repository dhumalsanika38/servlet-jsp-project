<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Contact Us</title>

<style>
body{
    margin:0;
    font-family:Arial;
    background:#f1f5f9;
}

.container{
    width:400px;
    margin:70px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    margin-bottom:20px;
}

input, textarea{
    width:100%;
    padding:12px;
    margin:10px 0;
    border:1px solid #ccc;
    border-radius:5px;
}

button{
    width:100%;
    padding:12px;
    background:#2563eb;
    color:white;
    border:none;
    border-radius:5px;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#1d4ed8;
}

.success{
    text-align:center;
    color:green;
    margin-bottom:10px;
}
</style>

</head>

<body>

<div class="container">

    <h2>Contact Us</h2>

    <!-- SUCCESS MESSAGE -->
    <div class="success">
        <% if(request.getParameter("success") != null) { %>
            Message sent successfully œ”
        <% } %>
    </div>

    <form action="contact" method="post">

        <input type="text"
               name="name"
               placeholder="Your Name" autocomplete="off"
               required>

        <input type="email"
               name="email"
               placeholder="Your Email" autocomplete="off"
               required>

        <textarea rows="4"
                  name="message"
                  placeholder="Your Message" autocomplete="off"
                  required></textarea>

        <button type="submit">
            Send Message
        </button>

    </form>

</div>

</body>
</html>