package com.locationapp.servlet;

import com.locationapp.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("register.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            String sql = """
                INSERT INTO USERS
                (ID, USERNAME, EMAIL, PASSWORD, ROLE, DATE_INSCRIPTION)
                VALUES (USER_SEQ.NEXTVAL, ?, ?, ?, 'USER', SYSDATE)
                """;

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, email);
            ps.setString(3, password);

            ps.executeUpdate();

            ps.close();
            con.close();

            request.setAttribute("success",
                    "Inscription réussie. Vous pouvez vous connecter.");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error",
                    "Erreur : " + e.getMessage());
        }

        request.getRequestDispatcher("register.jsp")
               .forward(request, response);
    }
}
