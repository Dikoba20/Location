<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Paiement réussi</title>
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
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .success-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            max-width: 500px;
            width: 100%;
            padding: 50px 40px;
            text-align: center;
            animation: zoomIn 0.5s ease-out;
        }

        @keyframes zoomIn {
            from {
                opacity: 0;
                transform: scale(0.8);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        .success-icon {
            font-size: 5em;
            margin-bottom: 20px;
            animation: bounce 1s ease;
        }

        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-20px); }
        }

        .success-container h1 {
            color: #4CAF50;
            font-size: 2em;
            margin-bottom: 15px;
        }

        .success-container p {
            color: #666;
            font-size: 1.1em;
            line-height: 1.6;
            margin-bottom: 10px;
        }

        .transaction-box {
            background: #f8f9ff;
            border: 2px dashed #667eea;
            border-radius: 15px;
            padding: 20px;
            margin: 30px 0;
        }

        .transaction-box .label {
            color: #666;
            font-size: 0.9em;
            margin-bottom: 8px;
        }

        .transaction-box .value {
            color: #333;
            font-size: 1.2em;
            font-weight: 600;
            font-family: 'Courier New', monospace;
        }

        .action-buttons {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }

        .btn {
            flex: 1;
            padding: 15px 30px;
            border: none;
            border-radius: 25px;
            font-size: 1em;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            text-align: center;
            display: inline-block;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }

        .btn-secondary {
            background: #f0f0f0;
            color: #333;
        }

        .btn-secondary:hover {
            background: #e0e0e0;
        }

        .info-box {
            background: #e8f5e9;
            border-left: 4px solid #4CAF50;
            padding: 15px;
            border-radius: 10px;
            margin-top: 20px;
            text-align: left;
            font-size: 0.9em;
            color: #2e7d32;
        }

        .checkmark {
            display: inline-block;
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: #4CAF50;
            position: relative;
            margin-bottom: 20px;
        }

        .checkmark::after {
            content: '';
            position: absolute;
            left: 28px;
            top: 14px;
            width: 15px;
            height: 30px;
            border: solid white;
            border-width: 0 5px 5px 0;
            transform: rotate(45deg);
        }

        @media (max-width: 768px) {
            .success-container {
                padding: 40px 25px;
            }

            .success-container h1 {
                font-size: 1.5em;
            }

            .action-buttons {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>

<div class="success-container">
    <div class="checkmark"></div>
    
    <h1>✅ Paiement réussi !</h1>
    
    <p>Votre paiement a été traité avec succès.</p>
    <p>Vous recevrez une confirmation par notification.</p>

    <%
        String transactionId = (String) session.getAttribute("transactionId");
        if (transactionId != null) {
    %>
        <div class="transaction-box">
            <div class="label">📋 Numéro de transaction</div>
            <div class="value"><%= transactionId %></div>
        </div>
    <%
        }
        // Nettoyer la session
        session.removeAttribute("paymentSuccess");
        session.removeAttribute("transactionId");
    %>

    <div class="info-box">
        <strong>ℹ️ Prochaines étapes :</strong><br>
        • Vous recevrez une notification de confirmation<br>
        • Le propriétaire sera informé de votre paiement<br>
        • Vous pouvez consulter vos réservations dans le dashboard
    </div>

    <div class="action-buttons">
        <a href="<%= request.getContextPath() %>/dashboard.jsp" class="btn btn-primary">
            🏠 Retour au dashboard
        </a>
        <a href="<%= request.getContextPath() %>/notifications" class="btn btn-secondary">
            🔔 Voir les notifications
        </a>
    </div>
</div>

</body>
</html>
