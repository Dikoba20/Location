package com.locationapp.servlet;

import com.locationapp.dao.ApartmentDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/approve-apartment")
public class ApproveApartmentServlet extends HttpServlet {

    private final ApartmentDAO apartmentDAO = new ApartmentDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        Long id = Long.parseLong(request.getParameter("id"));
        apartmentDAO.approveApartment(id);

        response.sendRedirect("apartments");
    }
}
