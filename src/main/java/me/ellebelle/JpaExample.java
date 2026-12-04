package me.ellebelle;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import java.util.Map;
import java.util.List;

public class JpaExample {
    public static void main(String[] args) {

        String password = System.getenv("DB_PASSWORD");

        EntityManagerFactory emf =
                Persistence.createEntityManagerFactory(
                        "vetclinic",
                        Map.of("jakarta.persistence.jdbc.password", password)
                );

        EntityManager em = emf.createEntityManager();

        List<Pet> pets = em.createQuery("SELECT p FROM Pet p", Pet.class)
                .getResultList();

        for (Pet pet : pets) {
            System.out.println(pet);
        }

        em.close();
        emf.close();
    }
}



/*
select * from pet
--> SQL:en från JdbcExample.java där jag själv skriver sql-frågan. createStatement() skapar ett Statement-objekt
som jag använder för att skicka SQL-frågan till db med executeQuery(sql). Jag får tillbara resultatet i ett
ResultSet för att sedan skriva ut det med en while-loop.

"SELECT p FROM Pet p", Pet.class
Hibernate:
    select
        p1_0.id,
        p1_0.name,
        p1_0.owner_id,
        p1_0.species
    from
        pet p1_0
--> Här har jag gjort en Pet-klass som har annoteringar som beskriver hur klassen och attributen
hör ihop med tabellen och kolumnerana i db. Sen gör Hibernate SQL-frågan utifrån min JPQL-fråga
och min entity-klass.

Skillnaden är att i JDBC använder jag * för att hämta alla kolumner, men i Hibernateskrivs varje
kolumn som ska hämtas och använder ett automatiskt genererat alias för tabellen pet.
Båda frågorna hämtar samma info.
 */