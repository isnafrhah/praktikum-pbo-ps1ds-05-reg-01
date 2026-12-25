package classes;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class JDBC {
    private Connection connection;
    private Statement statement;

    public JDBC() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            String url = "jdbc:mysql://localhost:3306/test?useSSL=false&serverTimezone=Asia/Jakarta";

            connection = DriverManager.getConnection(
                url,
                "root",
                "Isnafaru.24"
            );

            statement = connection.createStatement();

            System.out.println("Database connected");

        } catch (Exception e) {
            throw new RuntimeException(
                "Koneksi database gagal: " + e.getMessage(), e
            );
        }
    }

    public int runQuery(String query) {
        try {
            return statement.executeUpdate(query);
        } catch (SQLException e) {
            throw new RuntimeException(
                "Query gagal: " + e.getMessage(), e
            );
        }
    }

    public ResultSet getData(String query) {
        try {
            return statement.executeQuery(query);
        } catch (SQLException e) {
            throw new RuntimeException(
                "Gagal mengambil data: " + e.getMessage(), e
            );
        }
    }

    public ResultSet getUserByUsername(String username) {
        try {
            String query = "SELECT * FROM users WHERE username = ?";

            PreparedStatement preparedStatement =
                connection.prepareStatement(query);

            preparedStatement.setString(1, username);

            return preparedStatement.executeQuery();

        } catch (SQLException e) {
            throw new RuntimeException(
                "Gagal mencari user: " + e.getMessage(), e
            );
        }
    }

    public void disconnect() {
        try {
            if (statement != null) {
                statement.close();
            }

            if (connection != null) {
                connection.close();
            }

            System.out.println("Database disconnected");

        } catch (SQLException e) {
            throw new RuntimeException(
                "Gagal memutus koneksi: " + e.getMessage(), e
            );
        }
    }
}
