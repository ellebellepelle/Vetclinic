package me.ellebelle;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.ResultSet;

public class JdbcExample {
    public static void main(String[] args) {

        // url --> adressen till MySQL-servern, portnumret och namnet på databasen
        String url = "jdbc:mysql://127.0.0.1:3308/vetclinic";
        // user --> användarnamnet att logga in med
        String user = "root";
        // password lösen för att ansluta. Ist för att använda lösen direkt i koden använder jag
        // System.getenv("DB_PASSWORD")
        // --> java hämtar lösenordet från en miljövariabel.
        String password = System.getenv("DB_PASSWORD");

        // Connection --> anslutningen mellan javaprogrammet och db
        // DriverManager.getConnection() --> upprättar anslutningen med de uppgifter jag angett
        // Try-with-resources --> stänger anslutningen automatiskt
        // catch --> fångar ev fel ex ej igång server el fel lösen.
        try (Connection connection = DriverManager.getConnection(url, user, password)) {
            System.out.println("Ansluten till DB");


            String sql = "select * from pet";
            // skapa ett objekt för att skicka sql-fårgor genom min anslutning
            Statement statement = connection.createStatement();
            // skickar sql-frågan till MySQL och returnerar resultatet
            ResultSet result = statement.executeQuery(sql);
            // skriv ut alla djur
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
