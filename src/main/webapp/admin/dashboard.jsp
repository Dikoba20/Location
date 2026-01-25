<%@ page contentType="text/html;charset=UTF-8" %>
<%
String role = (String) session.getAttribute("role");
if (role == null || !role.equals("ADMIN")) {
    response.sendRedirect(request.getContextPath() + "/login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard Admin</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f4f6f8;
            margin: 0;
            padding: 0;
        }
        .header {
            background-color: #2c3e50;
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
            margin-bottom: 20px;
            border-radius: 6px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        a {
            text-decoration: none;
            color: white;
            background-color: #3498db;
            padding: 10px 15px;
            border-radius: 4px;
            display: inline-block;
            margin-top: 10px;
        }
        a:hover {
            background-color: #2980b9;
        }
    </style>
</head>

<body>

<div class="header">
    <h1>Dashboard Administrateur</h1>
</div>

<div class="container">

    <div class="card">
        <h3>Gestion des appartements</h3>
        <p>Valider ou refuser les appartements proposés.</p>
        <a href="<%=request.getContextPath()%>/admin/users">Voir tous les utilisateurs</a>
        
            Voir appartements
        </a>
    </div>

    <div class="card">
        <h3>Gestion des utilisateurs</h3>
        <p>Consulter les utilisateurs inscrits.</p>
        <a href="<%= request.getContextPath() %>/admin/users">
            Voir utilisateurs
        </a>
    </div>

    <div class="card">
        <h3>Paiements</h3>
        <p>Consulter les paiements effectués.</p>
        <a href="<%= request.getContextPath() %>/admin/payments">
            Voir paiements
        </a>
    </div>

    <div class="card">
        <h3>Déconnexion</h3>
        <a href="<%= request.getContextPath() %>/logout">
            Se déconnecter
        </a>
    </div>

</div>

</body>
</html>
