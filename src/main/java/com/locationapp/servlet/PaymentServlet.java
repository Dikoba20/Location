package com.locationapp.servlet;

import com.locationapp.dao.RentalDAO;
import com.locationapp.dao.NotificationDAO;
import com.locationapp.entity.Rental;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/payment")
public class PaymentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String reservationIdParam = request.getParameter("reservationId");

        if (reservationIdParam == null || reservationIdParam.isEmpty()) {
            response.sendRedirect("notifications");
            return;
        }

        try {
            int rentalId = Integer.parseInt(reservationIdParam);
            
            // Récupérer les détails de la réservation
            Rental rental = RentalDAO.getRentalById(rentalId);

            if (rental == null) {
                request.setAttribute("error", "Réservation introuvable");
                response.sendRedirect("notifications");
                return;
            }

            // Vérifier que c'est bien la réservation de l'utilisateur connecté
            if (rental.getTenantId() != userId) {
                request.setAttribute("error", "Accès non autorisé");
                response.sendRedirect("notifications");
                return;
            }

            // Vérifier que la réservation est bien en attente de paiement
            if (!"en_attente".equals(rental.getStatutPaiement())) {
                request.setAttribute("error", "Cette réservation a déjà été payée ou annulée");
                response.sendRedirect("notifications");
                return;
            }

            // Passer les données à la JSP
            request.setAttribute("rental", rental);
            request.getRequestDispatcher("/users/payment.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("notifications");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String rentalIdParam = request.getParameter("rentalId");
        String paymentMethod = request.getParameter("paymentMethod");

        try {
            int rentalId = Integer.parseInt(rentalIdParam);
            
            // Récupérer la réservation
            Rental rental = RentalDAO.getRentalById(rentalId);

            if (rental == null || rental.getTenantId() != userId) {
                request.setAttribute("error", "Erreur lors du paiement");
                response.sendRedirect("notifications");
                return;
            }

            // Générer un ID de transaction unique
            String transactionId = "TXN" + System.currentTimeMillis();

            // Enregistrer le paiement dans la base de données
            boolean paymentSuccess = RentalDAO.recordPayment(
                rentalId, 
                rental.getMontantTotal(), 
                paymentMethod, 
                transactionId
            );

            if (paymentSuccess) {
                // Mettre à jour le statut de paiement de la réservation
                RentalDAO.updatePaymentStatus(rentalId, "paye");

                // Créer une notification pour l'utilisateur
                NotificationDAO.createPaymentNotification(
                    userId, 
                    rentalId, 
                    "✅ Votre paiement de " + rental.getMontantTotal() + " MRU a été effectué avec succès. ID: " + transactionId
                );

                // Créer une notification pour l'admin (on le fera après)
                // Pour l'instant, rediriger avec succès
                request.getSession().setAttribute("paymentSuccess", true);
                request.getSession().setAttribute("transactionId", transactionId);
                response.sendRedirect("payment-success.jsp");
            } else {
                request.setAttribute("error", "Erreur lors du traitement du paiement");
                request.getRequestDispatcher("/users/payment.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur lors du paiement: " + e.getMessage());
            request.getRequestDispatcher("/users/payment.jsp").forward(request, response);
        }
    }
}