<%@ page session="true" %>
<%@ page import="java.sql.*" %>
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
<title>User Dashboard</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #acb6e5);
    margin: 0;
    padding: 20px;
}
.container {
    max-width: 900px;
    margin: auto;
    background-color: #fff;
    padding: 40px 50px;
    border-radius: 15px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.2);
}
h2 {
    color: #333;
    margin-bottom: 20px;
}
a.button {
    padding: 10px 20px;
    background-color: #28a745;
    color: #fff;
    border-radius: 8px;
    text-decoration: none;
    margin-right: 15px;
    font-size: 16px;
    transition: all 0.3s ease;
}
a.button:hover {
    background-color: #218838;
    transform: scale(1.05);
}
a.logout {
    background-color: #dc3545 !important;
}
a.logout:hover {
    background-color: #c82333 !important;
}
h3 {
    margin-top: 30px;
    color: #333;
}
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
    font-size: 16px;
}
th, td {
    border: 1px solid #ccc;
    padding: 12px 10px;
    text-align: left;
}
th {
    background-color: #007bff;
    color: #fff;
    font-weight: 600;
}
tr:nth-child(even) {
    background-color: #f9f9f9;
}
tr:hover {
    background-color: #f1f1f1;
}
</style>
</head>
<body>
<div class="container">
<h2>Welcome, <%= session.getAttribute("userName") %>!</h2>
<a href="fileComplaint.jsp" class="button">File New Complaint</a>
<a href="LogoutServlet" class="button logout">Logout</a>

<h3>Your Complaints</h3>
<table>
<tr><th>ID</th><th>Title</th><th>Description</th><th>Status</th></tr>
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3309/cmsdb","root","admin");
        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM complaints WHERE user_id=? ORDER BY created_at DESC");
        ps.setInt(1,(Integer)session.getAttribute("userId"));
        ResultSet rs = ps.executeQuery();
        while(rs.next()){
%>
<tr>
<td><%= rs.getInt("id") %></td>
<td><%= rs.getString("title") %></td>
<td><%= rs.getString("description") %></td>
<td><%= rs.getString("status") %></td>
</tr>
<%
        }
        rs.close(); ps.close(); con.close();
    } catch(Exception e){ e.printStackTrace(); }
%>
</table>
</div>
</body>
</html>
