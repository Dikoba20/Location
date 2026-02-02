package com.locationapp.servlet;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/updateRentalStatus")
public class UpdateRentalStatusServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Integer ownerId = (Integer) session.getAttribute("userId");
        String role = (String) session.getAttribute("role");

        if (ownerId == null || !"OWNER".equalsIgnoreCase(role)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String rentalIdStr = request.getParameter("rentalId");
        String action = request.getParameter("action"); // valider ou refuser

        if (rentalIdStr == null || action == null) {
            response.sendRedirect(request.getContextPath() + "/owner/myRentals.jsp");
            return;
        }

        int rentalId = Integer.parseInt(rentalIdStr);

        String URL = "jdbc:oracle:thin:@//localhost:1521/XEPDB1";
        String USER = "LOCATION";
        String PASS = "location123";

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(URL, USER, PASS);
            conn.setAutoCommit(false);

            // Récupérer tenant_id
            String selectTenant = "SELECT tenant_id FROM Rentals WHERE id = ?";
            PreparedStatement ps1 = conn.prepareStatement(selectTenant);
            ps1.setInt(1, rentalId);
            ResultSet rs = ps1.executeQuery();
            if (!rs.next()) {
                conn.close();
                response.sendRedirect(request.getContextPath() + "/owner/myRentals.jsp");
                return;
            }
            int tenantId = rs.getInt("tenant_id");

            // Mettre à jour le statut du paiement
            String newStatus = action.equalsIgnoreCase("valider") ? "valide" : "refuse";
            String updateRental = "UPDATE Rentals SET statut_paiement = ? WHERE id = ?";
            PreparedStatement ps2 = conn.prepareStatement(updateRental);
            ps2.setString(1, newStatus);
            ps2.setInt(2, rentalId);
            ps2.executeUpdate();

            // Créer notification
            String notifMessage = action.equalsIgnoreCase("valider") 
                ? "✅ Votre paiement pour la location a été validé par le propriétaire."
                : "❌ Votre paiement pour la location a été refusé par le propriétaire.";

            String insertNotif = "INSERT INTO Notifications (id, user_id, message, notif_type) " +
                                 "VALUES (notif_seq.NEXTVAL, ?, ?, ?)";
            PreparedStatement ps3 = conn.prepareStatement(insertNotif);
            ps3.setInt(1, tenantId);
            ps3.setString(2, notifMessage);
            ps3.setString(3, "PAYMENT");
            ps3.executeUpdate();

            conn.commit();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/owner/myRentals.jsp");
    }
}
