package com.locationapp.servlet;

import com.locationapp.entity.Apartment;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/admin/apartments")
public class AdminApartmentsServlet extends HttpServlet {

	private static final String DB_URL =
	        "jdbc:oracle:thin:@//localhost:1521/XEPDB1";
	private static final String DB_USER = "LOCATION";
	private static final String DB_PASS = "location123";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Apartment> apartments = new ArrayList<>();

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            String sql = "SELECT * FROM Apartments WHERE approved = 'N'";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Apartment apt = new Apartment();
                apt.setId(rs.getInt("id"));
                apt.setAdresse(rs.getString("adresse"));
                apt.setPrixParMois(rs.getDouble("prix_par_mois"));
                apt.setSuperficie(rs.getDouble("superficie"));
                apt.setDescription(rs.getString("description"));
                apt.setPhotos(rs.getString("photos"));
                apt.setStatut(rs.getString("statut"));
                apt.setApproved(rs.getString("approved"));

                apartments.add(apt);
            }

            conn.close();

        } catch (Exception e) {
            throw new ServletException(e);
        }

        request.setAttribute("apartments", apartments);
        request.getRequestDispatcher("/admin/apartments.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        int id = Integer.parseInt(request.getParameter("id"));

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            String sql;
            if ("approve".equals(action)) {
                sql = "UPDATE Apartments SET approved='Y' WHERE id=?";
            } else {
                sql = "DELETE FROM Apartments WHERE id=?";
            }

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
            conn.close();

        } catch (Exception e) {
            throw new ServletException(e);
        }

        response.sendRedirect(request.getContextPath() + "/admin/apartments");
    }
    
}
