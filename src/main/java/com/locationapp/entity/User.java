package com.locationapp.entity;

import jakarta.persistence.*;
import java.util.Date;

@Entity
@Table(name = "USERS") // Correspond à la table Oracle
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "user_seq_gen")
    @SequenceGenerator(name = "user_seq_gen", sequenceName = "USER_SEQ", allocationSize = 1)
    @Column(name = "ID")
    private int id;

    @Column(name = "USERNAME", nullable = false)
    private String username;

    @Column(name = "PASSWORD", nullable = false)
    private String password;

    @Column(name = "EMAIL", unique = true)
    private String email;

    @Column(name = "ROLE", nullable = false)
    private String role;

    @Column(name = "DATE_INSCRIPTION")
    @Temporal(TemporalType.DATE)
    private Date dateInscription;

    // ===== Constructeur =====
    public User() {}

    public User(String username, String password, String email, String role, Date dateInscription) {
        this.username = username;
        this.password = password;
        this.email = email;
        this.role = role;
        this.dateInscription = dateInscription;
    }

    // ===== Getters & Setters =====
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public Date getDateInscription() { return dateInscription; }
    public void setDateInscription(Date dateInscription) { this.dateInscription = dateInscription; }

    // ===== Optionnel : toString =====
    @Override
    public String toString() {
        return "User{" +
                "id=" + id +
                ", username='" + username + '\'' +
                ", email='" + email + '\'' +
                ", role='" + role + '\'' +
                ", dateInscription=" + dateInscription +
                '}';
    }
}
