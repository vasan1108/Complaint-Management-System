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
<title>My Complaints</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #acb6e5);
    margin: 0;
    padding: 20px;
}
.container {
    max-width: 950px;
    margin: auto;
    background-color: #fff;
    padding: 40px 50px;
    border-radius: 15px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.2);
}
h2 {
    color: #333;
    margin-bottom: 25px;
}
table {
    width: 100%;
    border-collapse: collapse;
    font-size: 16px;
}
th, td {
    padding: 12px 10px;
    text-align: left;
    border: 1px solid #ccc;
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
a.button, a.logout {
    display: inline-block;
    padding: 12px 20px;
    margin-top: 20px;
    border-radius: 8px;
    text-decoration: none;
    font-size: 16px;
    transition: all 0.3s ease;
}
a.button {
    background-color: #28a745;
    color: #fff;
}
a.button:hover {
    background-color: #218838;
    transform: scale(1.05);
}
a.logout {
    background-color: #dc3545;
    color: #fff;
    margin-left: 15px;
}
a.logout:hover {
    background-color: #c82333;
    transform: scale(1.05);
}
</style>
</head>
<body>
<div class="container">
<h2>My Complaints</h2>
<table>
<tr>
<th>ID</th>
<th>Title</th>
<th>Description</th>
<th>Status</th>
<th>Created At</th>
</tr>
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
<td><%= rs.getTimestamp("created_at") %></td>
</tr>
<%
        }
        rs.close(); ps.close(); con.close();
    } catch(Exception e){ e.printStackTrace(); }
%>
</table>

<a href="fileComplaint.jsp" class="button">File New Complaint</a>
<a href="LogoutServlet" class="logout">Logout</a>
</div>
</body>
</html>
