package com.locationapp.entity;

import jakarta.persistence.*;
import java.util.Date;

@Entity
@Table(name="PAYMENTS")
public class Payment<Rental> {

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "payment_seq")
    @SequenceGenerator(name="payment_seq", sequenceName="PAYMENT_SEQ", allocationSize=1)
    private Long id;

    @ManyToOne
    @JoinColumn(name="RENTAL_ID")
    private Rental rental;

    @Column(nullable=false)
    private Double montant;

    @Temporal(TemporalType.DATE)
    @Column(name="DATE_PAIEMENT")
    private Date date_paiement;

    @Column(length=50)
    private String methode;

    @Column(length=100)
    private String transaction_id;

    // getters & setters
}
