<%-- 
    Name: ABDUL MUHAIMIN BIN MARZUKI
    Student ID: S77048
    Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
    Date: 13/5/2026
--%>

<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Lab 6 - Task 1</title>
</head>
<body>
<h1>Lab 6 - Task 1 - Sample Insertion records into MySQL through JSP?s page</h1>
<%
    // Step 1: Declare variables
    String url = "jdbc:mysql://localhost:3307/CSA3203";
    String user = "root";
    String password = "admin"; // default XAMPP no password

    Connection conn = null;
    PreparedStatement ps = null;

    try {
        // Step 2: Load JDBC Driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Step 3: Establish Connection
        conn = DriverManager.getConnection(url, user, password);

        // Step 4: Prepare SQL Query
        String sql = "INSERT INTO FirstTable (message) VALUES (?)";
        ps = conn.prepareStatement(sql);

        // Step 5: Set Value
        ps.setString(1, "Welcome to access MySQL database with JSP...!");

        // Step 6: Execute Query
        int result = ps.executeUpdate();

        // Step 7: Display Output
        if(result > 0){
            out.println("<p>Record inserted successfully!</p>");
        }

        out.println("<h3>Steps to connect with MySQL database:</h3>");
        out.println("<ol>");
        out.println("<li>Load JDBC Driver</li>");
        out.println("<li>Establish Connection</li>");
        out.println("<li>Create SQL Statement</li>");
        out.println("<li>Execute Query</li>");
        out.println("<li>Close Connection</li>");
        out.println("</ol>");

    } catch(Exception e) {
        out.println("<p>Error: " + e.getMessage() + "</p>");
    } finally {
        // Step 8: Close Connection
        try {
            if(ps != null) ps.close();
            if(conn != null) conn.close();
        } catch(Exception e) {
            out.println(e);
        }
    }
%>
</body>
</html>