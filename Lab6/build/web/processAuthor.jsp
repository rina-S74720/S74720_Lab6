<%-- 
    Document   : processAuthor
    Created on : 14 May 2026, 3:37:51 am
    Author     : Huawei
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>

    <head>

        <title>Process Author</title>

    </head>

    <body>

        <h1>Author Registration Result</h1>

        <%

            // Receive Form Data
            String authno = request.getParameter("authno");
            String address = request.getParameter("address");
            String city = request.getParameter("city");
            String state = request.getParameter("state");
            String zip = request.getParameter("zip");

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
                String sql = "INSERT INTO Author "
                        + "(authno, address, city, state, zip) "
                        + "VALUES (?, ?, ?, ?, ?)";

                // Create PreparedStatement Object
                pstmt = conn.prepareStatement(sql);

                // Set Values
                pstmt.setString(1, authno);
                pstmt.setString(2, address);
                pstmt.setString(3, city);
                pstmt.setString(4, state);
                pstmt.setString(5, zip);

                // Execute Query
                pstmt.executeUpdate();

        %>

        <h2>Record Successfully Inserted!</h2>

        <table border="1" cellpadding="5">

            <tr>

                <th>Author No</th>
                <td><%= authno%></td>

            </tr>

            <tr>

                <th>Address</th>
                <td><%= address%></td>

            </tr>

            <tr>

                <th>City</th>
                <td><%= city%></td>

            </tr>

            <tr>

                <th>State</th>
                <td><%= state%></td>

            </tr>

            <tr>

                <th>Zip</th>
                <td><%= zip%></td>

            </tr>

        </table>

        <%

                // Close Connection
                pstmt.close();
                conn.close();

            } catch (Exception e) {

                out.println(e);

            }

        %>

    </body>
</html>
