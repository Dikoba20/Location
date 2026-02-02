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

@WebServlet("/admin/users")
public class UserManagementServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // ⚡ Récupérer toutes les demandes de location confirmées
        List<Rental> rentals = RentalDAO.getConfirmedRentals(); // méthode DAO à créer

        request.setAttribute("rentals", rentals);
        request.getRequestDispatcher("/WEB-INF/admin/users.jsp").forward(request, response);
    }
}
