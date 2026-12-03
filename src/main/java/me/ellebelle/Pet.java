package me.ellebelle;

import jakarta.persistence.*;

@Entity // klassen representerar data i db
@Table(name = "pet")  // anger vilken tabell klassen är kopplad till
public class Pet {
    // representerar tabellen pet i vetclinic-db

    @Id  // vilket attribut som motsvarar tabellens primärnyckel
    @GeneratedValue(strategy = GenerationType.IDENTITY)  // anger att id genereras sutomatiskt
    private int id;

    private String name;
    private String species;

    @Column(name = "owner_id")  // kopplar java-attributet ownerId till kolumnen owner_id (eftersom olika namn)
    private int ownerId;


    // skriva ut, eftersom Hibernate hämtar varje djurs rad som ett Pet-objekt
    @Override
    public String toString() {
        return  id + " " + name + " " + species + " " + ownerId;
    }
}
