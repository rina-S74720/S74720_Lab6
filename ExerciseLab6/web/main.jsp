<%-- 
    Document   : main
    Created on : 14 May 2026, 4:27:00 am
    Author     : Huawei
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

    <head>

        <title>Main Page</title>

    </head>

    <body>

        <h1>Welcome to the System</h1>

        <table border="1" cellpadding="5">

            <tr>

                <th>Username</th>
                <td><%= session.getAttribute("username")%></td>

            </tr>

            <tr>

                <th>First Name</th>
                <td><%= session.getAttribute("firstname")%></td>

            </tr>

            <tr>

                <th>Last Name</th>
                <td><%= session.getAttribute("lastname")%></td>

            </tr>

        </table>

    </body>
</html>
