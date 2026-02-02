package com.locationapp.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;
import java.nio.file.Path;
import java.sql.*;

@WebServlet("/addApartment")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,   // 1 MB
        maxFileSize = 5 * 1024 * 1024,     // 5 MB
        maxRequestSize = 10 * 1024 * 1024  // 10 MB
)
public class AddApartmentServlet extends HttpServlet {

    private static final String URL = "jdbc:oracle:thin:@//localhost:1521/XEPDB1";
    private static final String USER = "LOCATION";
    private static final String PASS = "location123";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        HttpSession session = request.getSession(false);
        Integer ownerId = (Integer) session.getAttribute("userId");

        if (ownerId == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String adresse = request.getParameter("adresse");
        String prixStr = request.getParameter("prix");
        String superficieStr = request.getParameter("superficie");
        String description = request.getParameter("description");

        try {
            // --- Gérer l'upload de la photo ---
            Part filePart = request.getPart("photo");
            String fileName = Path.of(filePart.getSubmittedFileName()).getFileName().toString();
            String uploadDir = getServletContext().getRealPath("/uploads");

            File uploadFolder = new File(uploadDir);
            if (!uploadFolder.exists()) uploadFolder.mkdirs();

            filePart.write(uploadDir + File.separator + fileName);

            String photos = fileName; // nom du fichier stocké dans la base

            // --- Connexion à Oracle ---
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(URL, USER, PASS);

            String sql = """
                    INSERT INTO Apartments
                    (id, owner_id, adresse, prix_par_mois, superficie, description, photos, statut, approved)
                    VALUES
                    (apt_seq.NEXTVAL, ?, ?, ?, ?, ?, ?, 'disponible', 'N')
                    """;

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, ownerId);
            ps.setString(2, adresse);
            ps.setDouble(3, Double.parseDouble(prixStr));
            ps.setDouble(4, Double.parseDouble(superficieStr));
            ps.setString(5, description);
            ps.setString(6, photos);

            int rows = ps.executeUpdate();
            conn.close();

            if (rows > 0) {
                session.setAttribute("successMsg", "L'appartement a été ajouté avec succès !");
            } else {
                session.setAttribute("errorMsg", "Erreur lors de l'ajout de l'appartement.");
            }

            response.sendRedirect(request.getContextPath() + "/owner/addApartment.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Erreur lors de l'ajout de l'appartement : " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/owner/addApartment.jsp");
        }
    }
}
