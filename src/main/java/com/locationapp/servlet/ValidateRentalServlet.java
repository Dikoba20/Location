package com.locationapp.servlet;

import com.locationapp.dao.RentalDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/validateRental")
public class ValidateRentalServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // 🔒 Sécurité admin
        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect("login");
            return;
        }

        int rentalId = Integer.parseInt(request.getParameter("rentalId"));
        String action = request.getParameter("action"); // accept / refuse

        if ("accept".equals(action)) {
            RentalDAO.acceptRental(rentalId);
        } else {
            RentalDAO.refuseRental(rentalId);
        }

        response.sendRedirect(request.getContextPath() + "/admin/rentals");
    }
}
