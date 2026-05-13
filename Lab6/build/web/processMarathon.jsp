<%-- 
    Document   : processMarathon
    Created on : 14 May 2026, 2:59:57 am
    Author     : Huawei
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="lab6.com.Marathon"%>
<%@page import="lab6.com.MarathonDAO"%>

<!DOCTYPE html>
<html>

    <head>

        <title>Process Marathon</title>

    </head>

    <body>

        <h1>Marathon Registration Result</h1>

        <%

            // Create Object Marathon
            Marathon marathon = new Marathon();

            // Assign Form Data
            marathon.setIcno(request.getParameter("icno"));
            marathon.setName(request.getParameter("name"));
            marathon.setCategory(request.getParameter("category"));

            // Create DAO Object
            MarathonDAO dao = new MarathonDAO();

            // Insert Record
            int result = dao.addRecord(marathon);

            if (result > 0) {

        %>

        <h2>Record Successfully Inserted!</h2>

        <table border="1" cellpadding="5">

            <tr>

                <th>IC Number</th>
                <td><%= marathon.getIcno()%></td>

            </tr>

            <tr>

                <th>Name</th>
                <td><%= marathon.getName()%></td>

            </tr>

            <tr>

                <th>Category</th>
                <td><%= marathon.getCategory()%></td>

            </tr>

        </table>

        <%

        } else {

        %>

        <h2>Failed to Insert Record!</h2>

        <%    }

        %>

    </body>
</html>