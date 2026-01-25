package com.locationapp.dao;

import com.locationapp.entity.Payment;
import jakarta.persistence.*;

import java.util.List;

public class PaymentDAO {

    private static final EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("locationPU");

    public List<Payment> findAll() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("SELECT p FROM Payment p", Payment.class)
                     .getResultList();
        } finally {
            em.close();
        }
    }
}
