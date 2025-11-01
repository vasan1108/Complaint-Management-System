<%@ page session="true" %>
<%
    if(session.getAttribute("userId") == null){
        response.sendRedirect("login.jsp?msg=Please+login+first");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>File Complaint</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #acb6e5);
    margin: 0;
    padding: 20px;
}
.container {
    max-width: 650px;
    margin: auto;
    background-color: #fff;
    padding: 40px 50px;
    border-radius: 15px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.2);
}
h2 {
    color: #333;
    margin-bottom: 25px;
    font-size: 28px;
}
label {
    display: block;
    margin: 10px 0 5px;
    font-size: 16px;
    color: #444;
}
input[type=text], textarea {
    width: 100%;
    padding: 14px;
    margin-bottom: 20px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 16px;
    transition: border-color 0.3s ease, box-shadow 0.3s ease;
}
input[type=text]:focus, textarea:focus {
    border-color: #007bff;
    box-shadow: 0 0 8px rgba(0,123,255,0.3);
    outline: none;
}
input[type=submit] {
    width: 100%;
    padding: 14px;
    background-color: #007bff;
    border: none;
    color: white;
    border-radius: 8px;
    font-size: 18px;
    cursor: pointer;
    transition: background-color 0.3s ease, transform 0.2s ease;
}
input[type=submit]:hover {
    background-color: #0056b3;
    transform: scale(1.05);
}
a.logout {
    display: inline-block;
    margin-top: 20px;
    padding: 10px 20px;
    color: #fff;
    background-color: #dc3545;
    text-decoration: none;
    font-weight: bold;
    border-radius: 8px;
    transition: all 0.3s ease;
}
a.logout:hover {
    background-color: #c82333;
    transform: scale(1.05);
}
</style>
</head>
<body>
<div class="container">
<h2>File a Complaint</h2>
<form action="ComplaintServlet" method="post">
    <label>Title:</label>
    <input type="text" name="title" placeholder="Enter complaint title" required>
    
    <label>Description:</label>
    <textarea name="description" rows="6" placeholder="Enter complaint details" required></textarea>
    
    <input type="submit" value="Submit Complaint">
</form>

<a href="userDashboard.jsp" class="logout">Back to Dashboard</a>
</div>
</body>
</html>
