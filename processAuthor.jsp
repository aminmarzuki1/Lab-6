<%-- 
    Name: ABDUL MUHAIMIN BIN MARZUKI
    Student ID: S77048
    Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
    Date: 13/5/2026
--%>

<%@ page import="java.sql.*" %>
<jsp:useBean id="author" class="lab6.com.Author" />
<jsp:setProperty name="author" property="*" />

<html>
<head>
    <title>Process Author</title>
</head>
<body>

<h1>Author Record Result</h1>

<%
    String url = "jdbc:mysql://localhost:3307/csa3203";
    String user = "root";
    String password = "admin";

    Connection conn = null;
    PreparedStatement ps = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, password);

        String sql = "INSERT INTO Author VALUES (?, ?, ?, ?, ?, ?)";
        ps = conn.prepareStatement(sql);

        ps.setString(1, author.getAuthno());
        ps.setString(2, author.getName());
        ps.setString(3, author.getAddress());
        ps.setString(4, author.getCity());
        ps.setString(5, author.getState());
        ps.setString(6, author.getZip());

        int result = ps.executeUpdate();

        if(result > 0){
            out.println("<p style='color:green;'>Author inserted successfully!</p>");
        }

    } catch(Exception e){
        out.println("Error: " + e.getMessage());
    } finally {
        try {
            if(ps != null) ps.close();
            if(conn != null) conn.close();
        } catch(Exception e){}
    }
%>
</body>
</html>