/*
 * Name: ABDUL MUHAIMIN BIN MARZUKI
 * Student ID: S77048
 * Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
 * Date: 13/5/2026
 */

package lab6.com;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Database {

    private static final String URL = "jdbc:mysql://localhost:3307/CSA3203";
    private static final String USER = "root";
    private static final String PASSWORD = "admin";

    public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    public static void closeConnection(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}