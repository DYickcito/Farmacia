package utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {
    private static final String url = "jdbc:mysql://localhost:3306/Farmacia";
    private static final String username = "root";
    private static final String password = "";

    public static Connection getConnection() {
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(url, username, password);
        } catch (ClassNotFoundException e){
            System.out.println(e);
        }catch (SQLException sqle) {
            System.out.println(sqle);
        }

        return conn;
    }
}
