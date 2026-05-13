<%-- 
    Document   : queryStudent
    Created on : 14 May 2026, 2:25:06 am
    Author     : Huawei
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>

<head>

    <title>Lab 6 - Task 4</title>

    <style>

        body {

            font-family: Arial;
            background-color: #f5f5f5;
            padding: 20px;

        }

        h1 {

            color: #333;

        }

        table {

            border-collapse: collapse;
            width: 80%;
            background-color: white;

        }

        th {

            background-color: #d291bc;
            color: white;
            padding: 12px;

        }

        td {

            padding: 10px;
            border: 1px solid #ccc;
            text-align: center;

        }

        tr:nth-child(even) {

            background-color: #f2f2f2;

        }

        tr:hover {

            background-color: #ffe6f2;

        }

    </style>

</head>

<body>

<h1>Lab 6 - Task 4: Retrieving record via JSP Page</h1>

<table>

    <tr>

        <th>Student ID</th>
        <th>Student Name</th>
        <th>Program</th>
        <th>Address</th>

    </tr>

<%

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {

        // Load JDBC Driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Connect Database
        conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3307/CSA3023",
                "root",
                ""
        );

        // Create Statement
        stmt = conn.createStatement();

        // SQL Query
        String sql = "SELECT * FROM Student";

        // Execute Query
        rs = stmt.executeQuery(sql);

        // Fetch Records
        while(rs.next()) {

%>

            <tr>

                <td><%= rs.getString("stuid") %></td>

                <td><%= rs.getString("stuname") %></td>

                <td><%= rs.getString("stuprogram") %></td>

                <td><%= rs.getString("address") %></td>

            </tr>

<%

        }

        // Close Connection
        rs.close();
        stmt.close();
        conn.close();

    }

    catch(Exception e) {

        out.println(e);

    }

%>

</table>

</body>
</html>
