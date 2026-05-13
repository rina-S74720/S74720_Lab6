package lab6.com;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class MarathonDAO {

    Connection conn;
    PreparedStatement pstmt;

    // Insert Record
    public int addRecord(Marathon marathon) {

        int status = 0;

        try {

            Database db = new Database();

            conn = db.getConnection();

            String sql = "INSERT INTO marathon "
                    + "(icno, name, category) "
                    + "VALUES (?, ?, ?)";

            pstmt = conn.prepareStatement(sql);

            pstmt.setString(1, marathon.getIcno());
            pstmt.setString(2, marathon.getName());
            pstmt.setString(3, marathon.getCategory());

            status = pstmt.executeUpdate();

            db.closeConnection();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;

    }

}
