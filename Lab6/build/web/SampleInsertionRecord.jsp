<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
    <head>
        <title>Sample Insertion Record</title>
    </head>

    <body>

        <h1>Lab 6 – Task 1 – Sample Insertion Records into MySQL through JSP Page</h1>

        <%
            Connection conn = null;
            Statement stmt = null;

            try {

                // Load MySQL Driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Create Connection
                conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3307/CSA3023",
                        "root",
                        ""
                );

                // Create Statement
                stmt = conn.createStatement();

                // SQL Insert Query
                String sql = "INSERT INTO FirstTable "
                        + "(id, name, program) "
                        + "VALUES "
                        + "('101', 'Ali', 'Software Engineering')";

                // Execute Query
                stmt.executeUpdate(sql);

                out.println("<h3>Record inserted successfully!</h3>");

            } catch (Exception e) {

                out.println("Error: " + e.getMessage());

            } finally {

                if (stmt != null) {
                    stmt.close();
                }

                if (conn != null) {
                    conn.close();
                }
            }

        %>

    </body>
</html>