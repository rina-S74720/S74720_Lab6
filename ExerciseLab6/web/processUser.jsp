<%-- 
    Document   : processUser
    Created on : 14 May 2026, 4:25:01 am
    Author     : Huawei
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>

    <head>

        <title>Process User</title>

    </head>

    <body>

        <h1>User Registration Result</h1>

        <%

            // Receive Form Data
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String firstname = request.getParameter("firstname");
            String lastname = request.getParameter("lastname");

            Connection conn = null;
            PreparedStatement pstmt = null;

            try {

                // Load JDBC Driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Database Connection
                conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3307/CSA3023",
                        "root",
                        ""
                );

                // SQL Query
                String sql = "INSERT INTO userprofile "
                        + "(username, password, firstname, lastname) "
                        + "VALUES (?, ?, ?, ?)";

                // PreparedStatement
                pstmt = conn.prepareStatement(sql);

                // Set Values
                pstmt.setString(1, username);
                pstmt.setString(2, password);
                pstmt.setString(3, firstname);
                pstmt.setString(4, lastname);

                // Execute Query
                pstmt.executeUpdate();

        %>

        <h2>Registration Successful!</h2>

        <table border="1" cellpadding="5">

            <tr>

                <th>Username</th>
                <td><%= username%></td>

            </tr>

            <tr>

                <th>First Name</th>
                <td><%= firstname%></td>

            </tr>

            <tr>

                <th>Last Name</th>
                <td><%= lastname%></td>

            </tr>

        </table>

        <%

                pstmt.close();
                conn.close();

            } catch (Exception e) {

                out.println(e);

            }

        %>

    </body>
</html>
