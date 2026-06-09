package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        try {
            System.out.println("🔵 Trying to connect to DB...");

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/bookbazaar",
                "root",
                "root"
            );

            System.out.println("🟢 DB CONNECTED SUCCESSFULLY");
            return con;

        } catch (Exception e) {
            System.out.println("🔴 DB CONNECTION FAILED");
            e.printStackTrace();
        }

        return null;
    }
}