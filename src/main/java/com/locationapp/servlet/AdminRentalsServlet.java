package com.locationapp.servlet;

import com.locationapp.dao.RentalDAO;
import com.locationapp.entity.Rental;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/rentals")
public class AdminRentalsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔐 Sécurité : admin uniquement
        String role = (String) request.getSession().getAttribute("role");
        if (role == null || !"ADMIN".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // 📥 Récupération des demandes en attente
        List<Rental> rentals = RentalDAO.getAllPending();

        // 🧠 Envoi vers la JSP
        request.setAttribute("rentals", rentals);
        request.getRequestDispatcher("/admin/rentals.jsp").forward(request, response);
    }
}
