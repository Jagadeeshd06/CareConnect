package com.careconnect.db;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/careconnect?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                "YOUR_DB_USER",
                "YOUR_DB_PASSWORD"
            );

        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}
