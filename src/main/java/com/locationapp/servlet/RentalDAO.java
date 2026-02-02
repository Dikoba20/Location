package com.locationapp.dao;

import com.locationapp.entity.Rental;
import com.locationapp.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RentalDAO {

    /**
     * Récupérer une réservation par son ID
     */
    public static Rental getRentalById(int rentalId) {
        String sql = "SELECT r.id, r.apartment_id, r.tenant_id, r.date_debut, r.date_fin, " +
                     "r.montant_total, r.statut_paiement, a.adresse, a.prix_par_mois " +
                     "FROM Rentals r " +
                     "JOIN Apartments a ON r.apartment_id = a.id " +
                     "WHERE r.id = ?";

        try (Connection conn = DatabaseConnection.getConnection1();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, rentalId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Rental rental = new Rental();
                rental.setId(rs.getInt("id"));
                rental.setApartmentId(rs.getInt("apartment_id"));
                rental.setTenantId(rs.getInt("tenant_id"));
                rental.setDateDebut(rs.getDate("date_debut"));
                rental.setDateFin(rs.getDate("date_fin"));
                rental.setMontantTotal(rs.getDouble("montant_total"));
                rental.setStatutPaiement(rs.getString("statut_paiement"));
                rental.setAdresse(rs.getString("adresse"));
                rental.setPrixParMois(rs.getDouble("prix_par_mois"));
                
                return rental;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    /**
     * Récupérer toutes les réservations en attente (pour l'admin)
     */
    public static List<Rental> getAllPending() {
        List<Rental> rentals = new ArrayList<>();
        String sql = "SELECT r.id, r.apartment_id, r.tenant_id, r.date_debut, r.date_fin, " +
                     "r.montant_total, r.statut_paiement, a.adresse, a.prix_par_mois, " +
                     "u.username as tenant_name " +
                     "FROM Rentals r " +
                     "JOIN Apartments a ON r.apartment_id = a.id " +
                     "JOIN Users u ON r.tenant_id = u.id " +
                     "WHERE r.statut_paiement = 'en_attente' " +
                     "ORDER BY r.id DESC";

        try (Connection conn = DatabaseConnection.getConnection1();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Rental rental = new Rental();
                rental.setId(rs.getInt("id"));
                rental.setApartmentId(rs.getInt("apartment_id"));
                rental.setTenantId(rs.getInt("tenant_id"));
                rental.setDateDebut(rs.getDate("date_debut"));
                rental.setDateFin(rs.getDate("date_fin"));
                rental.setMontantTotal(rs.getDouble("montant_total"));
                rental.setStatutPaiement(rs.getString("statut_paiement"));
                rental.setAdresse(rs.getString("adresse"));
                rental.setPrixParMois(rs.getDouble("prix_par_mois"));
                rental.setTenantId(rs.getString("tenant_name"));
                
                rentals.add(rental);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return rentals;
    }

    /**
     * Récupérer toutes les réservations (pour l'admin)
     */
    public static List<Rental> getAllRentals() {
        List<Rental> rentals = new ArrayList<>();
        String sql = "SELECT r.id, r.apartment_id, r.tenant_id, r.date_debut, r.date_fin, " +
                     "r.montant_total, r.statut_paiement, a.adresse, a.prix_par_mois, " +
                     "u.username as tenant_name " +
                     "FROM Rentals r " +
                     "JOIN Apartments a ON r.apartment_id = a.id " +
                     "JOIN Users u ON r.tenant_id = u.id " +
                     "ORDER BY r.id DESC";

        try (Connection conn = DatabaseConnection.getConnection1();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Rental rental = new Rental();
                rental.setId(rs.getInt("id"));
                rental.setApartmentId(rs.getInt("apartment_id"));
                rental.setTenantId(rs.getInt("tenant_id"));
                rental.setDateDebut(rs.getDate("date_debut"));
                rental.setDateFin(rs.getDate("date_fin"));
                rental.setMontantTotal(rs.getDouble("montant_total"));
                rental.setStatutPaiement(rs.getString("statut_paiement"));
                rental.setAdresse(rs.getString("adresse"));
                rental.setPrixParMois(rs.getDouble("prix_par_mois"));
                rental.setTenantId(rs.getString("tenant_name"));
                
                rentals.add(rental);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return rentals;
    }

    /**
     * Récupérer les réservations d'un utilisateur spécifique
     */
    public static List<Rental> getRentalsByUser(int userId) {
        List<Rental> rentals = new ArrayList<>();
        String sql = "SELECT r.id, r.apartment_id, r.tenant_id, r.date_debut, r.date_fin, " +
                     "r.montant_total, r.statut_paiement, a.adresse, a.prix_par_mois " +
                     "FROM Rentals r " +
                     "JOIN Apartments a ON r.apartment_id = a.id " +
                     "WHERE r.tenant_id = ? " +
                     "ORDER BY r.id DESC";

        try (Connection conn = DatabaseConnection.getConnection1();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Rental rental = new Rental();
                rental.setId(rs.getInt("id"));
                rental.setApartmentId(rs.getInt("apartment_id"));
                rental.setTenantId(rs.getInt("tenant_id"));
                rental.setDateDebut(rs.getDate("date_debut"));
                rental.setDateFin(rs.getDate("date_fin"));
                rental.setMontantTotal(rs.getDouble("montant_total"));
                rental.setStatutPaiement(rs.getString("statut_paiement"));
                rental.setAdresse(rs.getString("adresse"));
                rental.setPrixParMois(rs.getDouble("prix_par_mois"));
                
                rentals.add(rental);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return rentals;
    }

    /**
     * Enregistrer un paiement
     */
    public static boolean recordPayment(int rentalId, double montant, String methode, String transactionId) {
        String sql = "INSERT INTO Payments (id, rental_id, montant, date_paiement, methode, transaction_id) " +
                     "VALUES (payment_seq.NEXTVAL, ?, ?, SYSDATE, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection1();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, rentalId);
            stmt.setDouble(2, montant);
            stmt.setString(3, methode);
            stmt.setString(4, transactionId);

            int rows = stmt.executeUpdate();
            conn.commit();
            
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Mettre à jour le statut de paiement d'une réservation
     */
    public static boolean updatePaymentStatus(int rentalId, String status) {
        String sql = "UPDATE Rentals SET statut_paiement = ? WHERE id = ?";

        try (Connection conn = DatabaseConnection.getConnection1();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, status);
            stmt.setInt(2, rentalId);

            int rows = stmt.executeUpdate();
            conn.commit();
            
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Approuver une réservation (admin)
     */
    public static boolean approveRental(int rentalId) {
        String sql = "UPDATE Rentals SET statut_paiement = 'en_attente' WHERE id = ?";

        try (Connection conn = DatabaseConnection.getConnection1();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, rentalId);
            int rows = stmt.executeUpdate();
            conn.commit();
            
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Refuser une réservation (admin)
     */
    public static boolean rejectRental(int rentalId) {
        String sql = "UPDATE Rentals SET statut_paiement = 'refuse' WHERE id = ?";

        try (Connection conn = DatabaseConnection.getConnection1();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, rentalId);
            int rows = stmt.executeUpdate();
            conn.commit();
            
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Récupérer le propriétaire d'un appartement depuis une réservation
     */
    public static int getOwnerIdFromRental(int rentalId) {
        String sql = "SELECT a.owner_id FROM Rentals r " +
                     "JOIN Apartments a ON r.apartment_id = a.id " +
                     "WHERE r.id = ?";

        try (Connection conn = DatabaseConnection.getConnection1();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, rentalId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return rs.getInt("owner_id");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return -1;
    }

    /**
     * Récupérer le tenant_id d'une réservation
     */
    public static int getTenantIdFromRental(int rentalId) {
        String sql = "SELECT tenant_id FROM Rentals WHERE id = ?";

        try (Connection conn = DatabaseConnection.getConnection1();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, rentalId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return rs.getInt("tenant_id");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return -1;
    }

    /**
     * Créer une nouvelle réservation
     */
    public static int createRental(int apartmentId, int tenantId, Date dateDebut, 
                                   Date dateFin, double montantTotal) {
        String sql = "INSERT INTO Rentals (id, apartment_id, tenant_id, date_debut, date_fin, " +
                     "montant_total, statut_paiement) " +
                     "VALUES (apt_seq.NEXTVAL, ?, ?, ?, ?, ?, 'en_attente')";

        try (Connection conn = DatabaseConnection.getConnection1();
             PreparedStatement stmt = conn.prepareStatement(sql, new String[]{"id"})) {

            stmt.setInt(1, apartmentId);
            stmt.setInt(2, tenantId);
            stmt.setDate(3, new java.sql.Date(dateDebut.getTime()));
            stmt.setDate(4, new java.sql.Date(dateFin.getTime()));
            stmt.setDouble(5, montantTotal);

            int rows = stmt.executeUpdate();
            
            if (rows > 0) {
                ResultSet rs = stmt.getGeneratedKeys();
                if (rs.next()) {
                    int rentalId = rs.getInt(1);
                    conn.commit();
                    return rentalId;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return -1;
    }
}
