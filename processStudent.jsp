<%-- 
    Name: ABDUL MUHAIMIN BIN MARZUKI
    Student ID: S77048
    Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
    Date: 13/5/2026
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="lab6.com.Student"%>

<!DOCTYPE html>
<html>
<head>
    <title>Process Student</title>
</head>
<body>

<%
    try {

        Student student = new Student();

        student.setStuid(request.getParameter("stuid"));
        student.setStuname(request.getParameter("stuname"));
        student.setStuprogram(request.getParameter("stuprogram"));
        student.setAddress(request.getParameter("address"));

        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3307/csa3203",
                "root",
                "admin"
        );

        String sql = "INSERT INTO student VALUES (?,?,?,?)";

        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setString(1, student.getStuid());
        ps.setString(2, student.getStuname());
        ps.setString(3, student.getStuprogram());
        ps.setString(4, student.getAddress());

        int row = ps.executeUpdate();

        if(row > 0){
            out.println("<h2>Student record inserted successfully!</h2>");
            out.println("<a href='displayStudent.jsp'>View Student Records</a>");
        }
        else{
            out.println("Failed to insert record.");
        }

        ps.close();
        conn.close();

    } catch(Exception e){
        response.sendRedirect("errorStudent.jsp?msg=" + e.getMessage());
    }
%>

</body>
</html>