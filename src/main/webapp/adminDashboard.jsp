<%@ page session="true" %>
<%@ page import="java.sql.*" %>
<%
    if(session.getAttribute("userId") == null || !"admin".equalsIgnoreCase((String)session.getAttribute("role"))){
        response.sendRedirect("login.jsp?msg=Access+Denied");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #acb6e5);
    margin: 0;
    padding: 20px;
}
.container {
    max-width: 1000px;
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
a.logout {
    display: inline-block;
    margin-bottom: 20px;
    padding: 12px 20px;
    background-color: #dc3545;
    color: #fff;
    text-decoration: none;
    border-radius: 8px;
    transition: all 0.3s ease;
}
a.logout:hover {
    background-color: #c82333;
    transform: scale(1.05);
}
h3 {
    margin-top: 30px;
    color: #333;
}
table {
    width: 100%;
    border-collapse: collapse;
    font-size: 16px;
}
th, td {
    padding: 12px 10px;
    border: 1px solid #ccc;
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
button {
    padding: 8px 14px;
    background-color: #28a745;
    color: #fff;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: all 0.3s ease;
}
button:hover {
    background-color: #218838;
    transform: scale(1.05);
}
form.statusForm {
    display: inline-block;
    margin: 0;
}
select {
    padding: 6px 10px;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 14px;
    transition: all 0.2s ease;
}
select:focus {
    border-color: #007bff;
    outline: none;
    box-shadow: 0 0 8px rgba(0,123,255,0.3);
}
</style>
</head>
<body>
<div class="container">
<h2>Admin Dashboard</h2>
<a href="LogoutServlet" class="logout">Logout</a>

<h3>All Complaints</h3>
<table>
<tr><th>ID</th><th>User ID</th><th>Title</th><th>Description</th><th>Status</th><th>Update Status</th></tr>
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3309/cmsdb","root","admin");
        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM complaints ORDER BY created_at DESC");
        ResultSet rs = ps.executeQuery();
        while(rs.next()){
%>
<tr>
<td><%= rs.getInt("id") %></td>
<td><%= rs.getInt("user_id") %></td>
<td><%= rs.getString("title") %></td>
<td><%= rs.getString("description") %></td>
<td><%= rs.getString("status") %></td>
<td>
<form class="statusForm" action="UpdateStatusServlet" method="post">
<input type="hidden" name="complaintId" value="<%= rs.getInt("id") %>">
<select name="status">
    <option value="Pending" <%= "Pending".equals(rs.getString("status"))?"selected":"" %>>Pending</option>
    <option value="In Progress" <%= "In Progress".equals(rs.getString("status"))?"selected":"" %>>In Progress</option>
    <option value="Resolved" <%= "Resolved".equals(rs.getString("status"))?"selected":"" %>>Resolved</option>
</select>
<button type="submit">Update</button>
</form>
</td>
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
