package com.locationapp.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.sql.*;

@WebServlet("/addApartment")
@MultipartConfig(fileSizeThreshold = 1024 * 1024,    // 1MB
                 maxFileSize = 5 * 1024 * 1024,      // 5MB
                 maxRequestSize = 10 * 1024 * 1024)  // 10MB
public class AddApartmentServlet extends HttpServlet {

    private static final String URL = "jdbc:oracle:thin:@//localhost:1521/XEPDB1";
    private static final String USER = "LOCATION";
    private static final String PASS = "location123";

    // Dossier où les photos seront stockées
    private static final String UPLOAD_DIR = "uploads";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        Integer ownerId = (Integer) session.getAttribute("userId");

        String adresse = request.getParameter("adresse");
        String prixStr = request.getParameter("prix");
        String superficieStr = request.getParameter("superficie");
        String description = request.getParameter("description");

        Part photoPart = request.getPart("photo");
        String photoFileName = null;

        if (photoPart != null && photoPart.getSize() > 0) {
            // Nom de fichier unique
            photoFileName = System.currentTimeMillis() + "_" + photoPart.getSubmittedFileName();
            String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;

            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            try (InputStream input = photoPart.getInputStream()) {
                File file = new File(uploadDir, photoFileName);
                Files.copy(input, file.toPath());
            } catch (IOException e) {
                e.printStackTrace();
                session.setAttribute("errorMsg", "Erreur lors de l'enregistrement de la photo.");
                response.sendRedirect(request.getContextPath() + "/owner/addApartment.jsp");
                return;
            }
        }

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(URL, USER, PASS);

            String sql = "INSERT INTO Apartments " +
                    "(id, owner_id, adresse, prix_par_mois, superficie, description, photos, statut, approved) " +
                    "VALUES (apt_seq.NEXTVAL, ?, ?, ?, ?, ?, ?, 'disponible', 'N')";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, ownerId);
            ps.setString(2, adresse);
            ps.setDouble(3, Double.parseDouble(prixStr));
            ps.setDouble(4, Double.parseDouble(superficieStr));
            ps.setString(5, description);
            ps.setString(6, photoFileName);

            int rows = ps.executeUpdate();
            conn.close();

            if (rows > 0) {
                session.setAttribute("successMsg", "L'appartement a été ajouté avec succès ✅");
            } else {
                session.setAttribute("errorMsg", "Erreur lors de l'ajout de l'appartement. Veuillez réessayer.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Erreur : " + e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/owner/addApartment.jsp");
    }
}
