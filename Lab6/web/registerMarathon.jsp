<%-- 
    Document   : registerMarathon
    Created on : 14 May 2026, 2:43:38 am
    Author     : Huawei
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

    <head>

        <title>Register Marathon</title>

        <style>

            body {

                font-family: Arial;
                background-color: #f5f5f5;
                padding: 20px;

            }

            table {

                background-color: white;
                padding: 20px;
                border-radius: 10px;

            }

            td {

                padding: 10px;

            }

        </style>

    </head>

    <body>

        <h1>Marathon Registration Form</h1>

        <form action="processMarathon.jsp" method="post">

            <table>

                <tr>

                    <td>IC Number</td>
                    <td>:</td>

                    <td>

                        <input type="text"
                               name="icno"
                               required>

                    </td>

                </tr>

                <tr>

                    <td>Name</td>
                    <td>:</td>

                    <td>

                        <input type="text"
                               name="name"
                               required>

                    </td>

                </tr>

                <tr>

                    <td>Category</td>
                    <td>:</td>

                    <td>

                        <select name="category">

                            <option value="5KM">5KM</option>
                            <option value="10KM">10KM</option>
                            <option value="21KM">21KM</option>

                        </select>

                    </td>

                </tr>

                <tr>

                    <td colspan="3">

                        <input type="submit" value="Register">

                        <input type="reset" value="Cancel">

                    </td>

                </tr>

            </table>

        </form>

    </body>
</html>