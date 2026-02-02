package com.locationapp.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final String URL = "jdbc:oracle:thin:@//localhost:1521/XEPDB1";
    private static final String USER = "LOCATION";
    private static final String PASS = "location123";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email").trim();
        String password = request.getParameter("password").trim();

        HttpSession session = request.getSession(true);

        // ================= ADMIN HARDCODÉ =================
        if ("admin@location".equalsIgnoreCase(email) && "admin123".equals(password)) {
            session.setAttribute("userId", 1);
            session.setAttribute("role", "ADMIN");
            session.setAttribute("username", "admin");
            session.setAttribute("email", email);

            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
            return;
        }

        // ================= UTILISATEURS (TENANT OU OWNER) =================
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            try (Connection conn = DriverManager.getConnection(URL, USER, PASS)) {

                String sql = """
                    SELECT id, username, role
                    FROM users
                    WHERE LOWER(email) = LOWER(?) AND password = ?
                """;

                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, email);
                    ps.setString(2, password);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {

                            int userId = rs.getInt("id");
                            String username = rs.getString("username");
                            String role = rs.getString("role");

                            session.setAttribute("userId", userId);
                            session.setAttribute("username", username);
                            session.setAttribute("role", role);
                            session.setAttribute("email", email);

                            // 🔹 Redirection selon le rôle
                            switch (role.toUpperCase()) {
                            case "ADMIN":
                                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
                                break;

                            case "OWNER":
                                response.sendRedirect(request.getContextPath() + "/owner/dashboard.jsp");
                                break;

                            case "USER":
                                response.sendRedirect(request.getContextPath() + "/users/dashboard.jsp");
                                break;

                            default:
                                session.invalidate();
                                request.setAttribute("error", "Rôle utilisateur inconnu");
                                request.getRequestDispatcher("login.jsp").forward(request, response);
                                break;
                        

                            }
                            return;

                        } else {
                            request.setAttribute("error", "Email ou mot de passe incorrect");
                            request.getRequestDispatcher("login.jsp").forward(request, response);
                        }
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur serveur, veuillez réessayer plus tard");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
