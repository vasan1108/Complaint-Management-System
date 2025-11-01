<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Complaint Management System</title>
<style>
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #acb6e5);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}
.container {
    background-color: #fff;
    padding: 60px 80px;   /* increased padding */
    border-radius: 20px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.25);
    text-align: center;
    width: 600px;         /* increased width */
}
h1 {
    margin-bottom: 15px;
    color: #333;
    font-size: 32px;
}
p.tagline {
    color: #666;
    font-size: 16px;
    margin-bottom: 40px;
}
a {
    display: inline-block;
    margin: 15px 0;
    padding: 14px 40px;
    text-decoration: none;
    color: #fff;
    background-color: #007bff;
    border-radius: 10px;
    font-size: 18px;
    transition: all 0.3s ease;
    width: 80%;           /* button width */
}
a:hover {
    background-color: #0056b3;
    transform: scale(1.08);
}
.msg {
    color: red;
    margin-bottom: 25px;
    font-size: 15px;
}
</style>
</head>
<body>
<div class="container">
    <h1>Welcome</h1>
    <p class="tagline">Complaint Management System</p>

    <% String msg = request.getParameter("msg");
       if(msg != null){ %>
        <div class="msg"><%= msg %></div>
    <% } %>

    <a href="login.jsp">Login</a>
    <a href="register.jsp">Register</a>
</div>
</body>
</html>
