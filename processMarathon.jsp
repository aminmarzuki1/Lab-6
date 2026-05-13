<%-- 
    Name: ABDUL MUHAIMIN BIN MARZUKI
    Student ID: S77048
    Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
    Date: 13/5/2026
--%>

<%@page import="lab6.com.MarathonDAO"%>
<%@page import="lab6.com.Marathon"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:useBean id="m" class="lab6.com.Marathon" scope="request"/>
<jsp:setProperty name="m" property="*"/>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Process Marathon</title>

        <style>
            body {
                font-family: Arial;
                background-color: #f2f2f2;
            }

            .container {
                width: 500px;
                margin: auto;
                background: white;
                padding: 20px;
                margin-top: 50px;
                border-radius: 10px;
                box-shadow: 0 0 10px gray;
            }
        </style>
    </head>

    <body>

        <div class="container">

            <h2>Marathon Registration Result</h2>

            <%
                MarathonDAO dao = new MarathonDAO();

                boolean status = dao.addMarathon(m);

                if(status) {
            %>

            <h3>Registration Successful!</h3>

            <p><strong>Participant ID:</strong> <%=m.getParticipantID()%></p>
            <p><strong>Participant Name:</strong> <%=m.getParticipantName()%></p>
            <p><strong>Category:</strong> <%=m.getCategory()%></p>
            <p><strong>Email:</strong> <%=m.getEmail()%></p>

            <%
                } else {
            %>

            <h3>Registration Failed!</h3>

            <%
                }
            %>

        </div>

    </body>
</html>