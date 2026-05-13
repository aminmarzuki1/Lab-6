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
    <title>Main Page</title>
</head>
<body>

    <h1>Welcome to the System</h1>

    <h3>User Information</h3>

    <p>
        Username: <%= session.getAttribute("username") %>
    </p>

    <p>
        First Name: <%= session.getAttribute("firstname") %>
    </p>

    <p>
        Last Name: <%= session.getAttribute("lastname") %>
    </p>

</body>
</html>