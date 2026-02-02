package com.locationapp.entity;

public class Rental {

    private int id;
    private String username;
    private String adresse;
    private String dateDebut;
    private String dateFin;
    private String statutPaiement;

    // ✅ Constructeur vide (OBLIGATOIRE pour JSP)
    public Rental() {}

    // ✅ Constructeur pratique
    public Rental(int id, String username, String adresse,
                  String dateDebut, String dateFin, String statutPaiement) {
        this.id = id;
        this.username = username;
        this.adresse = adresse;
        this.dateDebut = dateDebut;
        this.dateFin = dateFin;
        this.statutPaiement = statutPaiement;
    }

    // ✅ Getters & Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getAdresse() {
        return adresse;
    }

    public void setAdresse(String adresse) {
        this.adresse = adresse;
    }

    public String getDateDebut() {
        return dateDebut;
    }

    public void setDateDebut(String dateDebut) {
        this.dateDebut = dateDebut;
    }

    public String getDateFin() {
        return dateFin;
    }

    public void setDateFin(String dateFin) {
        this.dateFin = dateFin;
    }

    public String getStatutPaiement() {
        return statutPaiement;
    }

    public void setStatutPaiement(String statutPaiement) {
        this.statutPaiement = statutPaiement;
    }

	public Object getTenantId() {
		// TODO Auto-generated method stub
		return null;
	}
}
