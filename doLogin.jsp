<%-- 
    Name: ABDUL MUHAIMIN BIN MARZUKI
    Student ID: S77048
    Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
    Date: 13/5/2026
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3307/CSA3203",
                "root",
                "admin"
        );

        String sql = "SELECT * FROM userprofile WHERE username=? AND password=?";

        ps = conn.prepareStatement(sql);
        ps.setString(1, username);
        ps.setString(2, password);

        rs = ps.executeQuery();

        if(rs.next()){
            session.setAttribute("username", rs.getString("username"));
            session.setAttribute("firstname", rs.getString("firstname"));
            session.setAttribute("lastname", rs.getString("lastname"));

            response.sendRedirect("main.jsp");
        }
        else{
            response.sendRedirect("login.jsp?msg=Invalid username or password..!" );
        }

    } catch(Exception e){
        out.println("Error: " + e.getMessage());
    }
    finally{
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(conn != null) conn.close();
    }
%>