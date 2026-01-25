package com.locationapp.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/validation")
public class ValidationServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String id = request.getParameter("id");

        if ("valider".equals(action)) {
            System.out.println("Validation de l'ID : " + id);
        } else if ("refuser".equals(action)) {
            System.out.println("Refus de l'ID : " + id);
        }

        response.sendRedirect("admin/dashboard.jsp");
    }
}
