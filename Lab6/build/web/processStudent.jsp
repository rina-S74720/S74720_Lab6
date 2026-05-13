<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>

    <head>
        <title>Process Student</title>
    </head>

    <body>

        <h1>Student Registration Result</h1>

        <!-- Create Student Object -->
        <jsp:useBean id="book"
                     class="lab6.com.Book"
                     scope="request"/>

        <!-- Assign Form Data into Bean -->
        <jsp:setProperty name="book" property="*"/>

        <%

            Connection conn = null;
            PreparedStatement pstmt = null;

            try {

                // Load Database Driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Create Database Connection
                conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3307/CSA3023",
                        "root",
                        ""
                );

                // SQL Query
                String sql = "INSERT INTO Student "
                        + "(stuid, stuname, stuprogram, address) "
                        + "VALUES (?, ?, ?, ?)";

                // Create PreparedStatement Object
                pstmt = conn.prepareStatement(sql);

                // Set Values
                pstmt.setString(1, book.getStuno());
                pstmt.setString(2, book.getName());
                pstmt.setString(3, book.getProgram());
                pstmt.setString(4, book.getAddress());

                // Execute Query
                pstmt.executeUpdate();

        %>

        <h2>Record Successfully Inserted!</h2>

        <table border="1" cellpadding="5">

            <tr>
                <th>Student No</th>
                <td><%= book.getStuno()%></td>
            </tr>

            <tr>
                <th>Name</th>
                <td><%= book.getName()%></td>
            </tr>

            <tr>
                <th>Program</th>
                <td><%= book.getProgram()%></td>
            </tr>

            <tr>
                <th>Address</th>
                <td><%= book.getAddress()%></td>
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