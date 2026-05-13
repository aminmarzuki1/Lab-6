<%-- 
    Name: ABDUL MUHAIMIN BIN MARZUKI
    Student ID: S77048
    Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
    Date: 13/5/2026
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>
    <title>Lab 6 - Task 4</title>

    <style>
        body{
            font-family: Arial;
        }

        table{
            border-collapse: collapse;
            width: 80%;
        }

        th, td{
            border: 1px solid black;
            padding: 10px;
            text-align: center;
        }

        th{
            background-color: lightgray;
        }
    </style>
</head>

<body>

<h1>Lab 6 - Task 4: Retrieving record via JSP Page</h1>

<table>

<tr>
    <th>Student ID</th>
    <th>Student Name</th>
    <th>Program</th>
    <th>Address</th>
</tr>

<%
    try {

        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3307/csa3203",
                "root",
                "admin"
        );

        Statement stmt = conn.createStatement();

        String sql = "SELECT * FROM student";

        ResultSet rs = stmt.executeQuery(sql);

        while(rs.next()) {
%>

<tr>
    <td><%= rs.getString("stuid") %></td>
    <td><%= rs.getString("stuname") %></td>
    <td><%= rs.getString("stuprogram") %></td>
    <td><%= rs.getString("address") %></td>
</tr>

<%
        }

        rs.close();
        stmt.close();
        conn.close();

    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

</table>

</body>
</html>