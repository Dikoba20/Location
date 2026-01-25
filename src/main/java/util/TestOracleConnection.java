package util;

import java.sql.DriverManager;

import jakarta.jms.Connection;

public class TestOracleConnection {
    public static void main(String[] args) throws Exception {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection conn = (Connection) DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:XE",
            "LOCATION",
            "location123"
        );
        System.out.println("Connexion OK !");
        conn.close();
    }
}
