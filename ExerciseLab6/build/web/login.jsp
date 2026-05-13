<%-- 
    Document   : login
    Created on : 14 May 2026, 4:25:36 am
    Author     : Huawei
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

    <head>

        <title>User Login</title>

    </head>

    <body>

        <h1>Login System</h1>

        <%

            String error = request.getParameter("error");

            if (error != null) {

        %>

        <p style="color:red;">

            Invalid username or password..!

        </p>

        <%    }

        %>

        <form action="doLogin.jsp" method="post">

            <table cellpadding="5">

                <tr>

                    <td>Username</td>
                    <td>:</td>

                    <td>

                        <input type="text"
                               name="username"
                               required>

                    </td>

                </tr>

                <tr>

                    <td>Password</td>
                    <td>:</td>

                    <td>

                        <input type="password"
                               name="password"
                               required>

                    </td>

                </tr>

                <tr>

                    <td colspan="3">

                        <input type="submit" value="Login">

                        <input type="reset" value="Cancel">

                    </td>

                </tr>

            </table>

        </form>

    </body>
</html>
