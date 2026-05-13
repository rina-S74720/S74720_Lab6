<%-- 
    Document   : doLogin
    Created on : 14 May 2026, 4:26:18 am
    Author     : Huawei
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.sql.*"%>

<%

    String username = request.getParameter("username");
    String password = request.getParameter("password");

    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {

        // Load Driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Database Connection
        conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3307/CSA3023",
                "root",
                ""
        );

        // SQL Query
        String sql = "SELECT * FROM userprofile "
                + "WHERE username=? AND password=?";

        // PreparedStatement
        pstmt = conn.prepareStatement(sql);

        pstmt.setString(1, username);
        pstmt.setString(2, password);

        // Execute Query
        rs = pstmt.executeQuery();

        // Validate Login
        if (rs.next()) {

            // Store Data in Session
            session.setAttribute(
                    "username",
                    rs.getString("username")
            );

            session.setAttribute(
                    "firstname",
                    rs.getString("firstname")
            );

            session.setAttribute(
                    "lastname",
                    rs.getString("lastname")
            );

            // Redirect to Main Page
            response.sendRedirect("main.jsp");

        } else {

            response.sendRedirect("login.jsp?error=1");

        }

        rs.close();
        pstmt.close();
        conn.close();

    } catch (Exception e) {

        out.println(e);

    }

%>
