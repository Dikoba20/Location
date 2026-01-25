package com.locationapp.servlet;

import com.locationapp.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/admin/users")  // <-- mapping pour /admin/users
public class UsersServlet extends HttpServlet {
    private static final String URL = "jdbc:oracle:thin:@localhost:1521:XE";
    private static final String USER = "etudiant1"; // ton utilisateur Oracle
    private static final String PASS = "ton_mot_de_passe";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<User> users = new ArrayList<>();

        try {
            // Charger le driver Oracle
            Class.forName("oracle.jdbc.driver.OracleDriver");

            // Connexion
            try (Connection conn = DriverManager.getConnection(URL, USER, PASS);
                 Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT id, username, email, role, date_inscription FROM Users")) {

                while (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setUsername(rs.getString("username"));
                    user.setEmail(rs.getString("email"));
                    user.setRole(rs.getString("role"));
                    user.setDateInscription(rs.getDate("date_inscription"));
                    users.add(user);
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }

        // Passer la liste à la JSP
        request.setAttribute("users", users);
        request.getRequestDispatcher("/admin/users.jsp").forward(request, response);
    }
}
