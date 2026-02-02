<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.locationapp.entity.Notification" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes notifications</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 900px;
            margin: 0 auto;
        }

        .header {
            background: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }

        .header-content h1 {
            color: #667eea;
            font-size: 2.2em;
            margin-bottom: 5px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .header-content p {
            color: #666;
            font-size: 1em;
        }

        .back-link {
            display: inline-block;
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            padding: 12px 25px;
            border: 2px solid #667eea;
            border-radius: 10px;
            transition: all 0.3s ease;
        }

        .back-link:hover {
            background: #667eea;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }

        .notifications-container {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .notification {
            background: #f8f9ff;
            border-left: 5px solid #2196F3;
            padding: 20px;
            margin-bottom: 15px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            animation: slideIn 0.4s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(-20px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .notification:hover {
            transform: translateX(5px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }

        .notification.success {
            border-left-color: #4CAF50;
            background: #f1f8f4;
        }

        .notification.error {
            border-left-color: #f44336;
            background: #fef5f5;
        }

        .notification.info {
            border-left-color: #2196F3;
            background: #f0f7ff;
        }

        .notification.warning {
            border-left-color: #FF9800;
            background: #fff8f0;
        }

        .notification-icon {
            font-size: 1.5em;
            margin-right: 10px;
            display: inline-block;
        }

        .notification-message {
            color: #333;
            font-size: 1em;
            line-height: 1.6;
            margin-bottom: 10px;
        }

        .notification-date {
            font-size: 0.85em;
            color: #777;
            display: flex;
            align-items: center;
            gap: 5px;
            margin-top: 10px;
        }

        .pay-button {
            display: inline-block;
            margin-top: 15px;
            padding: 12px 25px;
            background: linear-gradient(135deg, #4CAF50 0%, #45a049 100%);
            color: white;
            text-decoration: none;
            border-radius: 25px;
            font-weight: 600;
            font-size: 0.95em;
            transition: all 0.3s ease;
            box-shadow: 0 3px 10px rgba(76, 175, 80, 0.3);
        }

        .pay-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(76, 175, 80, 0.4);
        }

        .pay-button::before {
            content: "💳";
            margin-right: 8px;
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
        }

        .empty-state-icon {
            font-size: 5em;
            margin-bottom: 20px;
            opacity: 0.3;
        }

        .empty-state h3 {
            color: #333;
            margin-bottom: 10px;
            font-size: 1.5em;
        }

        .empty-state p {
            color: #666;
            font-size: 1em;
        }

        .notification-badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 0.75em;
            font-weight: 600;
            text-transform: uppercase;
            margin-left: 10px;
        }

        .badge-new {
            background: #FF9800;
            color: white;
        }

        .badge-read {
            background: #e0e0e0;
            color: #666;
        }

        @media (max-width: 768px) {
            .header {
                text-align: center;
            }

            .header-content h1 {
                font-size: 1.6em;
            }

            .notification {
                padding: 15px;
            }

            .pay-button {
                width: 100%;
                text-align: center;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <div class="header-content">
            <h1>🔔 Mes notifications</h1>
            <p>Restez informé de l'activité de votre compte</p>
        </div>
        <a href="<%= request.getContextPath() %>/dashboard.jsp" class="back-link">
            ← Retour au dashboard
        </a>
    </div>

    <div class="notifications-container">
        <%
            List<Notification> notifications = (List<Notification>) request.getAttribute("notifications");

            if (notifications == null || notifications.isEmpty()) {
        %>
            <div class="empty-state">
                <div class="empty-state-icon">🔔</div>
                <h3>Aucune notification</h3>
                <p>Vous n'avez pas de notifications pour le moment</p>
            </div>
        <%
            } else {
                for (Notification n : notifications) {
                    String message = n.getMessage();
                    boolean refuse = message.toLowerCase().contains("refus") || message.toLowerCase().contains("rejeté");
                    boolean accepte = message.toLowerCase().contains("acceptée") || 
                                     message.toLowerCase().contains("validée") || 
                                     message.toLowerCase().contains("approuvé");
                    
                    String notifClass = "info";
                    String icon = "ℹ️";
                    
                    if (refuse) {
                        notifClass = "error";
                        icon = "❌";
                    } else if (accepte) {
                        notifClass = "success";
                        icon = "✅";
                    } else if (message.toLowerCase().contains("paiement")) {
                        notifClass = "warning";
                        icon = "💰";
                    }
        %>
            <div class="notification <%= notifClass %>">
                <div class="notification-message">
                    <span class="notification-icon"><%= icon %></span>
                    <%= message %>
                </div>
                
                <div class="notification-date">
                    📅 <%= n.getCreatedAt() %>
                </div>

                <%-- Bouton paiement uniquement si demande acceptée --%>
                <% if (accepte && n.getRentalId() != null) { %>
                    <a class="pay-button" href="<%= request.getContextPath() %>/payment?reservationId=<%= n.getRentalId() %>">
                        Procéder au paiement
                    </a>
                <% } %>
            </div>
        <%
                }
            }
        %>
    </div>
</div>

</body>
</html>
