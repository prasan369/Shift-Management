package utils;
import java.sql.*;

public class DBConnect {
    private static final String URL = "jdbc:mysql://localhost:3306/shift_management";
    private static final String USER = "root";
    private static final String PASS = "";

    public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
