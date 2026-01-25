package com.locationapp.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    // OUVERTURE DE LA PAGE LOGIN
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("login.jsp")
               .forward(request, response);
    }

    // TRAITEMENT DU FORMULAIRE
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        HttpSession session = request.getSession();

        if ("admin@location".equals(email)
                && "admin123".equals(password)) {

            session.setAttribute("role", "ADMIN");
            response.sendRedirect("admin/dashboard.jsp");
            return;
        }

        request.setAttribute("error",
                "Email ou mot de passe incorrect");
        request.getRequestDispatcher("login.jsp")
               .forward(request, response);
    }
}
