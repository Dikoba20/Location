<%@ page import="java.sql.*" %>
<%
    int rentalId = Integer.parseInt(request.getParameter("id"));
    String action = request.getParameter("action");

    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection conn = DriverManager.getConnection(
        "jdbc:oracle:thin:@//localhost:1521/XEPDB1",
        "LOCATION",
        "location123"
    );

    if ("accept".equals(action)) {

        // 1️⃣ accepter la demande
        PreparedStatement ps1 = conn.prepareStatement(
            "UPDATE Rentals SET statut_paiement='accepte' WHERE id=?"
        );
        ps1.setInt(1, rentalId);
        ps1.executeUpdate();

        // 2️⃣ bloquer l’appartement
        PreparedStatement ps2 = conn.prepareStatement("""
            UPDATE Apartments
            SET statut='reserve'
            WHERE id = (
                SELECT apartment_id FROM Rentals WHERE id=?
            )
        """);
        ps2.setInt(1, rentalId);
        ps2.executeUpdate();

        ps1.close();
        ps2.close();

    } else if ("refuse".equals(action)) {

        PreparedStatement ps = conn.prepareStatement(
            "UPDATE Rentals SET statut_paiement='refuse' WHERE id=?"
        );
        ps.setInt(1, rentalId);
        ps.executeUpdate();
        ps.close();
    }

    conn.close();

    response.sendRedirect("rentals.jsp");
%>
