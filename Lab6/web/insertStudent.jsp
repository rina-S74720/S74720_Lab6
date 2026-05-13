<%-- 
    Document   : insertStudent
    Created on : 13 May 2026, 1:18:11 pm
    Author     : Huawei
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

    <head>

        <title>Insert Student</title>

    </head>

    <body>

        <h1>Student Registration Form</h1>

        <form action="processStudent.jsp" method="post">

            <table cellpadding="5">

                <!-- Student No -->
                <tr>

                    <td>Student No</td>
                    <td>:</td>

                    <td>

                        <input type="text"
                               name="stuno"
                               pattern="[A-Z]{2}[0-9]{5}"
                               required>

                    </td>

                </tr>

                <!-- Name -->
                <tr>

                    <td>Name</td>
                    <td>:</td>

                    <td>

                        <input type="text"
                               name="name"
                               required>

                    </td>

                </tr>

                <!-- Program -->
                <tr>

                    <td>Program</td>
                    <td>:</td>

                    <td>

                        <select name="program">

                            <option value="BSc with IM">
                                BSc with IM
                            </option>

                            <option value="BSc Soft. Eng.">
                                BSc Soft. Eng.
                            </option>

                            <option value="BSc in Robotics">
                                BSc in Robotics
                            </option>

                        </select>

                    </td>

                </tr>

                <!-- Address -->
                <tr>

                    <td>Address</td>
                    <td>:</td>

                    <td>

                        <input type="text"
                               name="address"
                               required>

                    </td>

                </tr>

                <!-- Buttons -->
                <tr>

                    <td colspan="3">

                        <input type="submit" value="Submit">

                        <input type="reset" value="Cancel">

                    </td>

                </tr>

            </table>

        </form>

    </body>
</html>