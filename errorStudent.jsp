<%-- 
    Name: ABDUL MUHAIMIN BIN MARZUKI
    Student ID: S77048
    Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
    Date: 13/5/2026
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" isErrorPage="true"%>

<!DOCTYPE html>
<html>
<head>
    <title>Error Page</title>
</head>
<body>

    <h1>Error Occurred!</h1>

    <p style="color:red;">
        <%= request.getParameter("msg") %>
    </p>

    <a href="insertStudent.jsp">Back</a>

</body>
</html>