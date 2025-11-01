package com.cms.servlets;

import java.io.*;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ComplaintServlet")
public class ComplaintServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("userId") == null){
            res.sendRedirect("login.jsp?msg=Please+login+first");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");
        String title = req.getParameter("title").trim();
        String description = req.getParameter("description").trim();

        System.out.println("Filing complaint: " + title + " / " + description);

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3309/cmsdb","root","admin");

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO complaints(user_id, title, description, status, created_at) VALUES(?, ?, ?, 'Pending', NOW())");
            ps.setInt(1, userId);
            ps.setString(2, title);
            ps.setString(3, description);

            int i = ps.executeUpdate();
            if(i > 0){
                res.sendRedirect("viewComplaints.jsp?msg=Complaint+filed+successfully");
            } else {
                res.sendRedirect("fileComplaint.jsp?msg=Error+filing+complaint");
            }

            ps.close();
            con.close();

        } catch(Exception e){
            e.printStackTrace();
            res.sendRedirect("fileComplaint.jsp?msg=Error+Occurred");
        }
    }
}
