<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>

<%
    String username = (String) session.getAttribute("username");
    Integer userId = (Integer) session.getAttribute("userId");

    String apartmentId = request.getParameter("apartmentId");
    String dateDebut = request.getParameter("dateDebut");
    String dateFin = request.getParameter("dateFin");

    boolean success = false;
    String errorMessage = "";

    // Vérification session + paramètres
    if (username == null || userId == null) {
        errorMessage = "Session invalide. Veuillez vous reconnecter.";
    } else if (apartmentId == null || dateDebut == null || dateFin == null) {
        errorMessage = "Informations manquantes dans le formulaire.";
    } else {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");

            Connection conn = DriverManager.getConnection(
                "jdbc:oracle:thin:@//localhost:1521/XEPDB1",
                "LOCATION",
                "location123"
            );

            String sql =
                "INSERT INTO Rentals " +
                "(id, apartment_id, tenant_id, date_debut, date_fin, statut_paiement) " +
                "VALUES (rental_seq.NEXTVAL, ?, ?, TO_DATE(?, 'YYYY-MM-DD'), TO_DATE(?, 'YYYY-MM-DD'), 'en_attente')";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(apartmentId));
            ps.setInt(2, userId);
            ps.setString(3, dateDebut);
            ps.setString(4, dateFin);

            ps.executeUpdate();

            ps.close();
            conn.close();

            success = true;

        } catch (Exception e) {
            errorMessage = "Erreur serveur lors de l'envoi de la demande.";
            e.printStackTrace(); // visible uniquement dans la console Tomcat
        }
    }
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Confirmation</title>

    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-color: #6366f1;
            --primary-dark: #4f46e5;
            --success-color: #10b981;
            --danger-color: #ef4444;
            --bg-primary: #f8fafc;
            --bg-secondary: #ffffff;
            --text-primary: #0f172a;
            --text-secondary: #64748b;
            --border-color: #e2e8f0;
            --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background: var(--bg-primary);
            color: var(--text-primary);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem 1rem;
            position: relative;
            overflow-x: hidden;
        }

        /* Background Animation */
        body::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle at 30% 50%, rgba(99, 102, 241, 0.1) 0%, transparent 50%),
                        radial-gradient(circle at 70% 50%, rgba(139, 92, 246, 0.1) 0%, transparent 50%);
            animation: rotate 20s linear infinite;
            z-index: 0;
        }

        @keyframes rotate {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .box {
            position: relative;
            z-index: 1;
            max-width: 580px;
            width: 100%;
            background: var(--bg-secondary);
            padding: 3rem 2.5rem;
            border-radius: 1.5rem;
            text-align: center;
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border-color);
            animation: slideUp 0.5s ease;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Success Icon */
        .icon-container {
            width: 100px;
            height: 100px;
            margin: 0 auto 1.5rem;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            animation: scaleIn 0.5s ease 0.2s both;
        }

        @keyframes scaleIn {
            from {
                transform: scale(0);
                opacity: 0;
            }
            to {
                transform: scale(1);
                opacity: 1;
            }
        }

        .icon-container.success {
            background: linear-gradient(135deg, rgba(16, 185, 129, 0.1), rgba(16, 185, 129, 0.2));
            border: 3px solid var(--success-color);
        }

        .icon-container.error {
            background: linear-gradient(135deg, rgba(239, 68, 68, 0.1), rgba(239, 68, 68, 0.2));
            border: 3px solid var(--danger-color);
        }

        .icon-container i {
            font-size: 3.5rem;
        }

        .icon-container.success i {
            color: var(--success-color);
        }

        .icon-container.error i {
            color: var(--danger-color);
        }

        /* Titles */
        h1 {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: var(--text-primary);
        }

        h1.success-title {
            color: var(--success-color);
        }

        h1.error {
            color: var(--danger-color);
        }

        /* Paragraphs */
        p {
            font-size: 1rem;
            line-height: 1.7;
            color: var(--text-secondary);
            margin-bottom: 0.75rem;
        }

        /* Info Box */
        .info-box {
            background: rgba(99, 102, 241, 0.05);
            border: 1px solid rgba(99, 102, 241, 0.2);
            border-radius: 0.75rem;
            padding: 1rem 1.25rem;
            margin: 1.5rem 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.75rem;
        }

        .info-box i {
            color: var(--primary-color);
            font-size: 1.25rem;
        }

        .info-box p {
            margin: 0;
        }

        /* Error Box */
        .error-box {
            background: rgba(239, 68, 68, 0.05);
            border: 1px solid rgba(239, 68, 68, 0.2);
            border-radius: 0.75rem;
            padding: 1rem 1.25rem;
            margin: 1.5rem 0;
            color: var(--danger-color);
        }

        .error-box p {
            margin: 0;
            color: var(--danger-color);
        }

        /* Link */
        a {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            margin-top: 1.5rem;
            padding: 0.875rem 1.75rem;
            text-decoration: none;
            color: white;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-dark));
            font-weight: 600;
            font-size: 1rem;
            border-radius: 0.75rem;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(99, 102, 241, 0.3);
        }

        a:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(99, 102, 241, 0.4);
        }

        a:active {
            transform: translateY(0);
        }

        /* Checkmark Animation */
        .checkmark {
            display: inline-block;
            animation: checkmark 0.5s ease 0.4s both;
        }

        @keyframes checkmark {
            0% {
                transform: scale(0) rotate(-45deg);
            }
            50% {
                transform: scale(1.2) rotate(-45deg);
            }
            100% {
                transform: scale(1) rotate(0deg);
            }
        }

        /* Responsive */
        @media (max-width: 576px) {
            .box {
                padding: 2rem 1.5rem;
            }

            h1 {
                font-size: 1.5rem;
            }

            .icon-container {
                width: 80px;
                height: 80px;
            }

            .icon-container i {
                font-size: 2.5rem;
            }
        }
    </style>
</head>

<body>

<div class="box">

    <% if (success) { %>
        <div class="icon-container success">
            <i class="bi bi-check-circle-fill checkmark"></i>
        </div>
        <h1 class="success-title">Demande envoyée</h1>
        <p>Votre demande de location a été enregistrée avec succès.</p>
        
        <div class="info-box">
            <i class="bi bi-clock-history"></i>
            <p>En attente de validation par l'administrateur</p>
        </div>
        
        <p style="font-size: 0.875rem; margin-top: 1rem;">
            Vous recevrez une notification dès que votre demande sera traitée.
        </p>
    <% } else { %>
        <div class="icon-container error">
            <i class="bi bi-x-circle-fill"></i>
        </div>
        <h1 class="error">Erreur</h1>
        
        <div class="error-box">
            <p><%= errorMessage %></p>
        </div>
        
        <p style="font-size: 0.875rem;">
            Veuillez réessayer ou contacter le support si le problème persiste.
        </p>
    <% } %>

    <a href="<%= request.getContextPath() %>/users/dashboard.jsp">
        <i class="bi bi-arrow-left"></i>
        Retour au dashboard
    </a>

</div>

</body>
</html>
