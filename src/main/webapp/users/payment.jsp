<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.locationapp.entity.Rental" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Procéder au paiement</title>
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

        .payment-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            max-width: 600px;
            width: 100%;
            padding: 40px;
            animation: slideIn 0.5s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .payment-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .payment-header h1 {
            color: #667eea;
            font-size: 2em;
            margin-bottom: 10px;
        }

        .payment-header p {
            color: #666;
            font-size: 1em;
        }

        .payment-icon {
            font-size: 4em;
            margin-bottom: 20px;
        }

        .rental-details {
            background: #f8f9ff;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
            border-left: 5px solid #667eea;
        }

        .rental-details h3 {
            color: #333;
            margin-bottom: 15px;
            font-size: 1.2em;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #e0e0e0;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            color: #666;
            font-weight: 500;
        }

        .detail-value {
            color: #333;
            font-weight: 600;
        }

        .total-amount {
            background: linear-gradient(135deg, #4CAF50 0%, #45a049 100%);
            color: white;
            padding: 20px;
            border-radius: 15px;
            text-align: center;
            margin: 25px 0;
            box-shadow: 0 5px 15px rgba(76, 175, 80, 0.3);
        }

        .total-amount .label {
            font-size: 0.9em;
            margin-bottom: 5px;
            opacity: 0.9;
        }

        .total-amount .amount {
            font-size: 2.5em;
            font-weight: bold;
        }

        .payment-methods {
            margin: 30px 0;
        }

        .payment-methods h3 {
            color: #333;
            margin-bottom: 20px;
            font-size: 1.1em;
        }

        .payment-option {
            display: flex;
            align-items: center;
            padding: 15px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            margin-bottom: 15px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .payment-option:hover {
            border-color: #667eea;
            background: #f8f9ff;
        }

        .payment-option input[type="radio"] {
            margin-right: 15px;
            width: 20px;
            height: 20px;
            cursor: pointer;
        }

        .payment-option label {
            display: flex;
            align-items: center;
            cursor: pointer;
            flex: 1;
            font-size: 1em;
        }

        .payment-option .icon {
            font-size: 1.5em;
            margin-right: 10px;
        }

        .payment-option.selected {
            border-color: #667eea;
            background: #f8f9ff;
            box-shadow: 0 3px 10px rgba(102, 126, 234, 0.2);
        }

        .form-actions {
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

        .error-message {
            background: #ffebee;
            color: #c62828;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            border-left: 4px solid #c62828;
        }

        .security-note {
            background: #fff3cd;
            border-left: 4px solid #ffc107;
            padding: 15px;
            border-radius: 10px;
            margin-top: 20px;
            font-size: 0.9em;
            color: #856404;
        }

        @media (max-width: 768px) {
            .payment-container {
                padding: 25px;
            }

            .payment-header h1 {
                font-size: 1.5em;
            }

            .total-amount .amount {
                font-size: 2em;
            }

            .form-actions {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>

<div class="payment-container">
    <div class="payment-header">
        <div class="payment-icon">💳</div>
        <h1>Paiement de la location</h1>
        <p>Finalisez votre réservation</p>
    </div>

    <%
        Rental rental = (Rental) request.getAttribute("rental");
        String error = (String) request.getAttribute("error");

        if (error != null) {
    %>
        <div class="error-message">
            ❌ <%= error %>
        </div>
    <%
        }

        if (rental != null) {
    %>

    <div class="rental-details">
        <h3>📋 Détails de la réservation</h3>
        <div class="detail-row">
            <span class="detail-label">Adresse :</span>
            <span class="detail-value"><%= rental.getAdresse() %></span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Date début :</span>
            <span class="detail-value"><%= rental.getDateDebut() %></span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Date fin :</span>
            <span class="detail-value"><%= rental.getDateFin() %></span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Réservation N° :</span>
            <span class="detail-value">#<%= rental.getId() %></span>
        </div>
    </div>

    <div class="total-amount">
        <div class="label">Montant total à payer</div>
        <div class="amount"><%= String.format("%.2f", rental.getMontantTotal()) %> MRU</div>
    </div>

    <form method="post" action="<%= request.getContextPath() %>/payment" id="paymentForm">
        <input type="hidden" name="rentalId" value="<%= rental.getId() %>">

        <div class="payment-methods">
            <h3>💰 Choisissez votre méthode de paiement</h3>

            <div class="payment-option" onclick="selectPayment(this, 'carte')">
                <input type="radio" name="paymentMethod" value="carte" id="carte" required>
                <label for="carte">
                    <span class="icon">💳</span>
                    <span>Carte bancaire</span>
                </label>
            </div>

            <div class="payment-option" onclick="selectPayment(this, 'orange_money')">
                <input type="radio" name="paymentMethod" value="orange_money" id="orange_money">
                <label for="orange_money">
                    <span class="icon">📱</span>
                    <span>Orange Money</span>
                </label>
            </div>

            <div class="payment-option" onclick="selectPayment(this, 'mauricash')">
                <input type="radio" name="paymentMethod" value="mauricash" id="mauricash">
                <label for="mauricash">
                    <span class="icon">💰</span>
                    <span>Mauricash</span>
                </label>
            </div>

            <div class="payment-option" onclick="selectPayment(this, 'virement')">
                <input type="radio" name="paymentMethod" value="virement" id="virement">
                <label for="virement">
                    <span class="icon">🏦</span>
                    <span>Virement bancaire</span>
                </label>
            </div>
        </div>

        <div class="security-note">
            🔒 <strong>Paiement sécurisé</strong> - Vos informations sont protégées et cryptées
        </div>

        <div class="form-actions">
            <a href="<%= request.getContextPath() %>/notifications" class="btn btn-secondary">
                ← Annuler
            </a>
            <button type="submit" class="btn btn-primary">
                Confirmer le paiement →
            </button>
        </div>
    </form>

    <%
        } else {
    %>
        <div class="error-message">
            ❌ Impossible de charger les détails de la réservation
        </div>
        <div class="form-actions">
            <a href="<%= request.getContextPath() %>/notifications" class="btn btn-secondary">
                ← Retour aux notifications
            </a>
        </div>
    <%
        }
    %>
</div>

<script>
    function selectPayment(element, value) {
        // Retirer la classe selected de tous les éléments
        document.querySelectorAll('.payment-option').forEach(option => {
            option.classList.remove('selected');
        });
        
        // Ajouter la classe selected à l'élément cliqué
        element.classList.add('selected');
        
        // Cocher le radio button
        document.getElementById(value).checked = true;
    }

    // Validation du formulaire
    document.getElementById('paymentForm').addEventListener('submit', function(e) {
        const selectedMethod = document.querySelector('input[name="paymentMethod"]:checked');
        
        if (!selectedMethod) {
            e.preventDefault();
            alert('Veuillez sélectionner une méthode de paiement');
            return false;
        }

        // Confirmation avant paiement
        const amount = '<%= rental != null ? String.format("%.2f", rental.getMontantTotal()) : "0" %>';
        const confirmed = confirm('Confirmer le paiement de ' + amount + ' MRU ?');
        
        if (!confirmed) {
            e.preventDefault();
            return false;
        }
    });
</script>

</body>
</html>
