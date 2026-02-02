package com.locationapp.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.DriverManager;
import java.util.List;

@WebServlet("/user/apartments")
public class ApartmentsServlet extends HttpServlet {

    private static final String URL = "jdbc:oracle:thin:@localhost:1521/XEPDB1";
    private static final String USER = "LOCATION";
    private static final String PASS = "password";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Apartment> apartments = new ArrayList<>();

        try (Connection con = DriverManager.getConnection(URL, USER, PASS);
             PreparedStatement ps = con.prepareStatement(
                 "SELECT * FROM apartments WHERE approved = 'Y' AND statut = 'disponible'")) {

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Apartment a = new Apartment();
                a.setId(rs.getInt("id"));
                a.setAdresse(rs.getString("adresse"));
                a.setPrixParMois(rs.getDouble("prix_par_mois"));
                a.setSuperficie(rs.getDouble("superficie"));
                a.setDescription(rs.getString("description"));
                a.setPhotos(rs.getString("photos"));
                a.setStatut(rs.getString("statut"));
                a.setApproved(rs.getString("approved"));

                apartments.add(a);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("apartments", apartments);
        req.getRequestDispatcher("/user/dashboard.jsp").forward(req, resp);
    }
}
