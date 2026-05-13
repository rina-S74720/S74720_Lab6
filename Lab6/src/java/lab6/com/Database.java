package lab6.com;

import java.sql.Connection;
import java.sql.DriverManager;

public class Database {

    Connection conn;

    // Get Database Connection
    public Connection getConnection() {

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3307/CSA3023",
                    "root",
                    ""
            );

        } catch (Exception e) {

            e.printStackTrace();

        }

        return conn;

    }

    // Close Connection
    public void closeConnection() {

        try {

            conn.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

    }

}
