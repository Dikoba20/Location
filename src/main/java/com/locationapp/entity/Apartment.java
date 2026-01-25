package com.locationapp.entity;

public class Apartment {

    private int id;
    private String adresse;
    private double prixParMois;
    private double superficie;
    private String description;
    private String photos;
    private String statut;
    private String approved;

    // ===== GETTERS =====
    public int getId() {
        return id;
    }

    public String getAdresse() {
        return adresse;
    }

    public double getPrixParMois() {
        return prixParMois;
    }

    public double getSuperficie() {
        return superficie;
    }

    public String getDescription() {
        return description;
    }

    public String getPhotos() {
        return photos;
    }

    public String getStatut() {
        return statut;
    }

    public String getApproved() {
        return approved;
    }

    // ===== SETTERS =====
    public void setId(int id) {
        this.id = id;
    }

    public void setAdresse(String adresse) {
        this.adresse = adresse;
    }

    public void setPrixParMois(double prixParMois) {
        this.prixParMois = prixParMois;
    }

    public void setSuperficie(double superficie) {
        this.superficie = superficie;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public void setPhotos(String photos) {
        this.photos = photos;
    }

    public void setStatut(String statut) {
        this.statut = statut;
    }

    public void setApproved(String approved) {
        this.approved = approved;
    }
}
