<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>

<%
    // Vérification simple : utilisateur connecté
    String username = (String) session.getAttribute("username");

    if (username == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // Récupération de l'appartement
    String apartmentId = request.getParameter("id");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Demande de location</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-color: #6366f1;
            --primary-dark: #4f46e5;
            --secondary-color: #8b5cf6;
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

        .container {
            position: relative;
            z-index: 1;
            max-width: 560px;
            width: 100%;
            margin: 2rem auto;
            background: var(--bg-secondary);
            padding: 2.5rem;
            border-radius: 1.5rem;
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border-color);
        }

        h1 {
            text-align: center;
            margin-bottom: 2rem;
            font-size: 1.875rem;
            font-weight: 700;
            color: var(--text-primary);
            position: relative;
        }

        h1::before {
            content: '📋';
            display: block;
            font-size: 3rem;
            margin-bottom: 1rem;
        }

        label {
            display: block;
            margin-top: 1.5rem;
            font-weight: 600;
            font-size: 0.875rem;
            color: var(--text-primary);
        }

        input {
            width: 100%;
            padding: 0.875rem 1rem;
            margin-top: 0.5rem;
            border-radius: 0.75rem;
            border: 1px solid var(--border-color);
            font-size: 0.9375rem;
            color: var(--text-primary);
            background: var(--bg-secondary);
            transition: all 0.2s ease;
            outline: none;
            font-family: 'Inter', sans-serif;
        }

        input:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.1);
        }

        input:hover {
            border-color: var(--primary-color);
        }

        input[type="date"] {
            cursor: pointer;
        }

        button {
            width: 100%;
            margin-top: 2rem;
            padding: 1rem;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-dark));
            border: none;
            color: white;
            border-radius: 0.75rem;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(99, 102, 241, 0.3);
            font-family: 'Inter', sans-serif;
        }

        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(99, 102, 241, 0.4);
            background: linear-gradient(135deg, var(--primary-dark), var(--primary-color));
        }

        button:active {
            transform: translateY(0);
        }

        .info {
            text-align: center;
            margin-top: 1.5rem;
            color: var(--text-secondary);
            font-size: 0.875rem;
            padding: 1rem 1.25rem;
            background: rgba(99, 102, 241, 0.05);
            border: 1px solid rgba(99, 102, 241, 0.2);
            border-radius: 0.75rem;
            line-height: 1.6;
        }

        .back {
            display: inline-block;
            text-align: center;
            margin-top: 1.5rem;
            text-decoration: none;
            color: var(--primary-color);
            font-weight: 600;
            font-size: 0.9375rem;
            padding: 0.75rem 1.25rem;
            border-radius: 0.75rem;
            transition: all 0.2s ease;
            width: 100%;
            box-sizing: border-box;
        }

        .back:hover {
            background: var(--bg-primary);
            transform: translateX(-4px);
        }

        @media (max-width: 576px) {
            .container {
                padding: 2rem 1.5rem;
                margin: 1rem;
            }

            h1 {
                font-size: 1.5rem;
            }

            h1::before {
                font-size: 2.5rem;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Demande de location</h1>

    <form action="<%= request.getContextPath() %>/users/louerAction.jsp" method="post">

        <!-- ID appartement -->
        <input type="hidden" name="apartmentId" value="<%= apartmentId %>">

        <label>Date de début</label>
        <input type="date" name="dateDebut" required>

        <label>Date de fin</label>
        <input type="date" name="dateFin" required>

        <button type="submit">Envoyer la demande</button>
    </form>

    <p class="info">
        ⏳ Votre demande sera envoyée à l'administrateur pour validation.
    </p>

    <a href="<%= request.getContextPath() %>/users/dashboard.jsp" class="back">
        ⬅ Retour au dashboard
    </a>

</div>

</body>
</html>
