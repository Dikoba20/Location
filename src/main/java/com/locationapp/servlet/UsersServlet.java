package com.locationapp.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private static final String URL =
            "jdbc:oracle:thin:@localhost:1521/XEPDB1";
    private static final String USER = "LOCATION";
    private static final String PASS = "location123";

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/login.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Sécurité cache
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Nettoyer ancienne session
        HttpSession oldSession = request.getSession(false);
        if (oldSession != null) {
            oldSession.invalidate();
        }

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");

            Connection conn = DriverManager.getConnection(URL, USER, PASS);

            String sql = """
                SELECT id, username, role
                FROM users
                WHERE email = ? AND password = ?
            """;

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession session = request.getSession(true);

                session.setAttribute("userId", rs.getInt("id"));
                session.setAttribute("username", rs.getString("username"));
                session.setAttribute("role", rs.getString("role"));

                String role = rs.getString("role");

                if ("ADMIN".equals(role)) {
                    response.sendRedirect(
                        request.getContextPath() + "/admin/dashboard.jsp"
                    );
                } else {
                    response.sendRedirect(
                        request.getContextPath() + "/user/dashboard.jsp"
                    );
                }

            } else {
                request.setAttribute(
                    "error",
                    "Email ou mot de passe incorrect"
                );
                request.getRequestDispatcher("/login.jsp")
                       .forward(request, response);
            }

            rs.close();
            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute(
                "error",
                "Erreur serveur, veuillez réessayer"
            );
            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
        }
    }
}
