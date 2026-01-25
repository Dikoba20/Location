package com.locationapp.servlet;

import com.locationapp.dao.PaymentDAO;
import com.locationapp.entity.Payment;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/payments")
public class PaymentsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        PaymentDAO dao = new PaymentDAO();
        List<Payment> payments = dao.findAll();

        req.setAttribute("payments", payments);
        req.getRequestDispatcher("/admin/payments.jsp")
           .forward(req, resp);
    }
}
