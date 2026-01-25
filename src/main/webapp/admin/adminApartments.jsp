<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Appartements en attente</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 90%;
            margin: 30px auto;
            background: #fff;
            padding: 20px;
            border-radius: 6px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        h2 {
            margin-bottom: 20px;
        }

        .back {
            margin-bottom: 20px;
        }

        .back a {
            text-decoration: none;
            color: #fff;
            background: #007bff;
            padding: 8px 15px;
            border-radius: 4px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: left;
        }

        th {
            background: #f0f0f0;
        }

        .empty {
            text-align: center;
            padding: 20px;
            color: #777;
        }

        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .btn-approve {
            background-color: #28a745;
            color: white;
        }

        .btn-reject {
            background-color: #dc3545;
            color: white;
        }
    </style>
</head>
<body>

<div class="container">

    <h2>Appartements en attente de validation</h2>

    <!-- Bouton retour -->
    <div class="back">
        <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">
            ← Retour au dashboard
        </a>
    </div>

    <!-- Si aucun appartement -->
    <c:if test="${empty apartments}">
        <div class="empty">
            Aucun appartement à valider
        </div>
    </c:if>

    <!-- Tableau des appartements -->
    <c:if test="${not empty apartments}">
        <table>
            <tr>
                <th>ID</th>
                <th>Adresse</th>
                <th>Prix / mois</th>
                <th>Superficie</th>
                <th>Description</th>
                <th>Actions</th>
            </tr>

            <c:forEach var="apt" items="${apartments}">
                <tr>
                    <td>${apt.id}</td>
                    <td>${apt.adresse}</td>
                    <td>${apt.prixParMois}</td>
                    <td>${apt.superficie} m²</td>
                    <td>${apt.description}</td>
                    <td>
                        <form action="${pageContext.request.contextPath}/admin/apartments" method="post" style="display:inline;">
                            <input type="hidden" name="id" value="${apt.id}">
                            <input type="hidden" name="action" value="approve">
                            <button class="btn btn-approve" type="submit">Valider</button>
                        </form>

                        <form action="${pageContext.request.contextPath}/admin/apartments" method="post" style="display:inline;">
                            <input type="hidden" name="id" value="${apt.id}">
                            <input type="hidden" name="action" value="reject">
                            <button class="btn btn-reject" type="submit">Refuser</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </c:if>

</div>

</body>
</html>
