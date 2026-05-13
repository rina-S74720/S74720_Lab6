<%-- 
    Document   : insertAuthor.jsp
    Created on : 13 May 2026, 12:41:25 pm
    Author     : Huawei
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

    <head>
        <title>Insert Author</title>
    </head>

    <body>

        <h1>Author Registration Form</h1>

        <form action="processAuthor.jsp" method="post">

            <table cellpadding="5">

                <!-- Author Number -->
                <tr>
                    <td>Author No</td>
                    <td>:</td>
                    <td>
                        <input type="text" name="authno" required>
                    </td>
                </tr>

                <!-- Address -->
                <tr>
                    <td>Address</td>
                    <td>:</td>
                    <td>
                        <input type="text" name="address" required>
                    </td>
                </tr>

                <!-- City -->
                <tr>
                    <td>City</td>
                    <td>:</td>
                    <td>
                        <input type="text" name="city" required>
                    </td>
                </tr>

                <!-- State -->
                <tr>
                    <td>State</td>
                    <td>:</td>
                    <td>
                        <input type="text" name="state" required>
                    </td>
                </tr>

                <tr>
                    <td>Zip</td>
                    <td>:</td>
                    <td>
                        <select name="zip">

                            <option value="21030">21030</option>
                            <option value="07000">07000</option>
                            <option value="09400">09400</option>
                            <option value="08200">08200</option>
                            <option value="21020">21020</option>

                        </select>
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