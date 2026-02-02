package com.locationapp.servlet;

import com.locationapp.dao.NotificationDAO;
import com.locationapp.entity.Notification;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/notifications")
public class NotificationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        List<Notification> notifications =
                NotificationDAO.getNotificationsByUser(userId);

        request.setAttribute("notifications", notifications);
        request.getRequestDispatcher("/users/notifications.jsp")
               .forward(request, response);
    }
}
