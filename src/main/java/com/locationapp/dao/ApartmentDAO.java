package com.locationapp.dao;

import com.locationapp.config.JpaUtil;
import com.locationapp.entity.Apartment;
import jakarta.persistence.EntityManager;
import java.util.List;

public class ApartmentDAO {

    // 🔹 Récupérer appartements NON validés
    public List<Apartment> findPendingApartments() {
        EntityManager em = JpaUtil.getEntityManager();
        List<Apartment> list = em.createQuery(
                "SELECT a FROM Apartment a WHERE a.approved = 'N'",
                Apartment.class
        ).getResultList();
        em.close();
        return list;
    }

    // 🔹 Valider appartement
    public void approveApartment(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        em.getTransaction().begin();

        Apartment apt = em.find(Apartment.class, id);
        if (apt != null) {
            apt.setApproved("Y");
            apt.setStatut("disponible");
        }

        em.getTransaction().commit();
        em.close();
    }

    // 🔹 Refuser appartement
    public void rejectApartment(int id) {
        EntityManager em = JpaUtil.getEntityManager();
        em.getTransaction().begin();

        Apartment apt = em.find(Apartment.class, id);
        if (apt != null) {
            em.remove(apt);
        }

        em.getTransaction().commit();
        em.close();
    }

	public void validateApartment(int id) {
		// TODO Auto-generated method stub
		
	}

	
}
