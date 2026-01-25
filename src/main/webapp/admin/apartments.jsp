<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.locationapp.entity.Apartment" %>

<%
    // Sécurité : admin uniquement
    String role = (String) session.getAttribute("role");
    if (role == null || !"ADMIN".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Apartment> apartments =
            (List<Apartment>) request.getAttribute("apartments");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Appartements en attente</title>
    <style>
        body {
            font-family: Arial;
            background: #f4f6f8;
            margin: 0;
            padding: 0;
        }
        .header {
            background: #2c3e50;
            color: white;
            padding: 15px;
            text-align: center;
        }
        .container {
            padding: 30px;
        }
        .card {
            background: white;
            padding: 20px;
            margin-bottom: 15px;
            border-radius: 6px;
            box-shadow: 0 0 8px rgba(0,0,0,0.1);
        }
        .actions form {
            display: inline;
        }
        button {
            padding: 8px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            color: white;
        }
        .btn-approve {
            background: #27ae60;
        }
        .btn-reject {
            background: #c0392b;
        }
        .back {
            margin-bottom: 20px;
        }
        .back a {
            background: #34495e;
            color: white;
            padding: 10px 15px;
            text-decoration: none;
            border-radius: 4px;
        }
    </style>
</head>

<body>

<div class="header">
    <h2>Appartements en attente de validation</h2>
</div>

<div class="container">

    <!-- BOUTON RETOUR -->
    <div class="back">
        <a href="<%= request.getContextPath() %>/admin/dashboard.jsp">
            ← Retour au dashboard
        </a>
    </div>

<%
    if (apartments == null || apartments.isEmpty()) {
%>
        <p style="text-align:center;">Aucun appartement à valider</p>
<%
    } else {
        for (Apartment apt : apartments) {
%>

    <div class="card">
        <p><strong>ID :</strong> <%= apt.getId() %></p>
        <p><strong>Adresse :</strong> <%= apt.getAdresse() %></p>
        <p><strong>Prix / mois :</strong> <%= apt.getPrixParMois() %></p>
        <p><strong>Statut :</strong> <%= apt.getStatut() %></p>

        <div class="actions">
            <!-- VALIDER -->
            <form action="<%= request.getContextPath() %>/admin/apartments" method="post">
                <input type="hidden" name="id" value="<%= apt.getId() %>">
                <input type="hidden" name="action" value="approve">
                <button class="btn-approve">Valider</button>
            </form>

            <!-- REFUSER -->
            <form action="<%= request.getContextPath() %>/admin/apartments" method="post">
                <input type="hidden" name="id" value="<%= apt.getId() %>">
                <input type="hidden" name="action" value="reject">
                <button class="btn-reject">Refuser</button>
            </form>
        </div>
    </div>

<%
        }
    }
%>

</div>

</body>
</html>
