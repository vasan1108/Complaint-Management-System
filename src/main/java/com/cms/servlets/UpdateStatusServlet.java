package com.cms.servlets;
import java.io.*;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet("/UpdateStatusServlet")
public class UpdateStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if(session == null || !"admin".equalsIgnoreCase((String)session.getAttribute("role"))){
            res.sendRedirect("login.jsp?msg=Access+Denied");
            return;
        }

        int complaintId = Integer.parseInt(req.getParameter("complaintId"));
        String status = req.getParameter("status");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3309/cmsdb","root","admin");
            PreparedStatement ps = con.prepareStatement(
                "UPDATE complaints SET status=? WHERE id=?");
            ps.setString(1, status);
            ps.setInt(2, complaintId);

            ps.executeUpdate();
            ps.close();
            con.close();

            res.sendRedirect("adminDashboard.jsp");
        } catch(Exception e){
            e.printStackTrace();
            res.sendRedirect("adminDashboard.jsp?msg=Error+Updating+Status");
        }
    }
}
