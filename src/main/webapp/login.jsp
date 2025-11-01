<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #acb6e5);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}
.container {
    background-color: #fff;
    padding: 50px 60px;
    border-radius: 15px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.2);
    width: 450px;
    text-align: center;
}
.container h2 {
    margin-bottom: 25px;
    color: #333;
    font-size: 28px;
}
label {
    display: block;
    text-align: left;
    margin: 8px 0 5px;
    font-size: 15px;
    color: #444;
}
input {
    width: 100%;
    padding: 14px;
    margin-bottom: 15px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 16px;
    transition: border-color 0.3s ease, box-shadow 0.3s ease;
}
input:focus {
    border-color: #007bff;
    box-shadow: 0 0 8px rgba(0,123,255,0.3);
    outline: none;
}
button {
    width: 100%;
    padding: 14px;
    background-color: #007bff;
    color: #fff;
    border: none;
    border-radius: 8px;
    font-size: 18px;
    cursor: pointer;
    transition: background-color 0.3s ease, transform 0.2s ease;
}
button:hover {
    background-color: #0056b3;
    transform: scale(1.05);
}
.message {
    color: green;
    margin-top: 15px;
    font-size: 14px;
}
a {
    display: block;
    margin-top: 20px;
    text-decoration: none;
    color: #007bff;
    font-size: 15px;
    transition: color 0.3s ease;
}
a:hover {
    color: #0056b3;
    text-decoration: underline;
}
</style>
</head>
<body>
<div class="container">
    <h2>Login</h2>
    <form action="LoginServlet" method="post">
        <label>Email:</label>
        <input type="text" name="email" placeholder="Enter your email" required>
        
        <label>Password:</label>
        <input type="password" name="password" placeholder="Enter your password" required>
        
        <button type="submit">Login</button>
    </form>

    <p class="message">
        <% if(request.getParameter("msg") != null) { out.print(request.getParameter("msg")); } %>
    </p>
    <a href="register.jsp">Don't have an account? Register</a>
</div>
</body>
</html>
