package com.locationapp.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/apartment-details")
public class ApartmentDetailsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        // plus tard : récupérer l’appartement depuis la base
        request.setAttribute("apartmentId", id);

        request.getRequestDispatcher("/details.jsp").forward(request, response);
    }
}
