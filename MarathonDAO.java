/*
 * Name: ABDUL MUHAIMIN BIN MARZUKI
 * Student ID: S77048
 * Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
 * Date: 13/5/2026
 */

package lab6.com;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class MarathonDAO {

    public boolean addMarathon(Marathon marathon) {

        boolean status = false;
        Connection conn = null;

        try {
            conn = Database.getConnection();

            String sql = "INSERT INTO marathon VALUES (?, ?, ?, ?)";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, marathon.getParticipantID());
            ps.setString(2, marathon.getParticipantName());
            ps.setString(3, marathon.getCategory());
            ps.setString(4, marathon.getEmail());

            int row = ps.executeUpdate();

            if (row > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            Database.closeConnection(conn);
        }

        return status;
    }
}