package com.cms.servlets;

import java.io.*;
import java.sql.*;
import java.util.ArrayList;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check if admin is logged in
        if(session == null || !"admin".equalsIgnoreCase((String)session.getAttribute("role"))) {
            res.sendRedirect("login.jsp?msg=Access+Denied");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3309/cmsdb", "root", "admin");

            PreparedStatement ps = con.prepareStatement("SELECT * FROM complaints ORDER BY created_at DESC");
            ResultSet rs = ps.executeQuery();

            // Create a list of complaints to pass to JSP
            ArrayList<Complaint> complaints = new ArrayList<>();
            while(rs.next()) {
                complaints.add(new Complaint(
                    rs.getInt("id"),
                    rs.getInt("user_id"),
                    rs.getString("title"),
                    rs.getString("description"),
                    rs.getString("status"),
                    rs.getTimestamp("created_at")
                ));
            }

            req.setAttribute("complaintsList", complaints);
            rs.close();
            ps.close();
            con.close();

            // Forward to admin dashboard JSP
            req.getRequestDispatcher("adminDashboard.jsp").forward(req, res);

        } catch(Exception e) {
            e.printStackTrace();
            res.sendRedirect("login.jsp?msg=Error+Loading+Dashboard");
        }
    }
}
