package me.ellebelle;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.ResultSet;

public class JdbcExample {
    public static void main(String[] args) {

        String url = "jdbc:mysql://127.0.0.1:3308/vetclinic";
        String user = "root";
        String password = System.getenv("DB_PASSWORD");

        String sql = "select * from pet";

        try (Connection connection = DriverManager.getConnection(url, user, password);
            Statement statement = connection.createStatement();
            ResultSet result = statement.executeQuery(sql)) {

            System.out.println("Ansluten till DB");

            while (result.next()) {
                int id = result.getInt("id");
                String name = result.getString("name");
                String species = result.getString("species");
                int ownerId = result.getInt("owner_id");

                System.out.println(id + " " + name + " " + species + " " + ownerId);
            }
        }
        catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }
}
