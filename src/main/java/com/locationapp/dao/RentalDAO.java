package com.locationapp.dao;

import com.locationapp.entity.Rental;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RentalDAO {

    private static final String URL = "jdbc:oracle:thin:@//localhost:1521/XEPDB1";
    private static final String USER = "LOCATION";
    private static final String PASS = "location123";

    /* ============================
       ADMIN : demandes en attente
       ============================ */
    public static List<Rental> getAllPending() {

        List<Rental> list = new ArrayList<>();

        String sql = """
            SELECT r.id,
                   u.username,
                   a.adresse,
                   TO_CHAR(r.date_debut, 'YYYY-MM-DD') AS date_debut,
                   TO_CHAR(r.date_fin, 'YYYY-MM-DD') AS date_fin,
                   r.statut_paiement
            FROM rentals r
            JOIN users u ON r.tenant_id = u.id
            JOIN apartments a ON r.apartment_id = a.id
            WHERE r.statut_paiement = 'en_attente'
            ORDER BY r.id DESC
        """;

        try (Connection conn = DriverManager.getConnection(URL, USER, PASS);
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Rental r = new Rental(
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("adresse"),
                    rs.getString("date_debut"),
                    rs.getString("date_fin"),
                    rs.getString("statut_paiement")
                );
                list.add(r);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    /* ============================
       ADMIN : accepter location
       ============================ */
    public static void acceptRental(int rentalId) {

        String updateSql = """
            UPDATE rentals
            SET statut_paiement = 'ACCEPTEE'
            WHERE id = ?
        """;

        String notifSql = """
            INSERT INTO notifications (id, user_id, message, is_read, created_at)
            SELECT notif_seq.NEXTVAL,
                   tenant_id,
                   'Votre demande de location a été acceptée. Vous pouvez procéder au paiement.',
                   'N',
                   SYSDATE
            FROM rentals
            WHERE id = ?
        """;

        try (Connection conn = DriverManager.getConnection(URL, USER, PASS)) {

            try (PreparedStatement ps = conn.prepareStatement(updateSql)) {
                ps.setInt(1, rentalId);
                ps.executeUpdate();
            }

            try (PreparedStatement ps = conn.prepareStatement(notifSql)) {
                ps.setInt(1, rentalId);
                ps.executeUpdate();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* ============================
       ADMIN : refuser location
       ============================ */
    public static void refuseRental(int rentalId) {

        String updateSql = """
            UPDATE rentals
            SET statut_paiement = 'REFUSEE'
            WHERE id = ?
        """;

        String notifSql = """
            INSERT INTO notifications (id, user_id, message, is_read, created_at)
            SELECT notif_seq.NEXTVAL,
                   tenant_id,
                   'Votre demande de location a été refusée par l’administrateur.',
                   'N',
                   SYSDATE
            FROM rentals
            WHERE id = ?
        """;

        try (Connection conn = DriverManager.getConnection(URL, USER, PASS)) {

            try (PreparedStatement ps = conn.prepareStatement(updateSql)) {
                ps.setInt(1, rentalId);
                ps.executeUpdate();
            }

            try (PreparedStatement ps = conn.prepareStatement(notifSql)) {
                ps.setInt(1, rentalId);
                ps.executeUpdate();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

	public static List<Rental> getConfirmedRentals() {
		// TODO Auto-generated method stub
		return null;
	}

	public static List<Rental> getActiveRentals() {
		// TODO Auto-generated method stub
		return null;
	}
}
