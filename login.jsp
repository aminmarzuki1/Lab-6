<%-- 
    Name: ABDUL MUHAIMIN BIN MARZUKI
    Student ID: S77048
    Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
    Date: 13/5/2026
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
</head>
<body>

    <h1>User Login</h1>

    <form action="doLogin.jsp" method="post">
        <table>
            <tr>
                <td>Username:</td>
                <td><input type="text" name="username" required></td>
            </tr>

            <tr>
                <td>Password:</td>
                <td><input type="password" name="password" required></td>
            </tr>

            <tr>
                <td colspan="2">
                    <input type="submit" value="Login">
                    <input type="reset" value="Cancel">
                </td>
            </tr>
        </table>
    </form>

    <p style="color:red;">
        <%= request.getParameter("msg") != null ? request.getParameter("msg") : "" %>
    </p>

</body>
</html>