<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.locationapp.entity.User" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Liste des utilisateurs</title>
    <style>
        body { font-family: Arial; background: #f4f6f8; margin:0; padding:0;}
        .container { width:90%; margin:30px auto; background:#fff; padding:20px; border-radius:6px; box-shadow:0 0 10px rgba(0,0,0,0.1);}
        h2 { margin-bottom:20px; }
        .back a { text-decoration:none; color:#fff; background:#007bff; padding:8px 15px; border-radius:4px; }
        table { width:100%; border-collapse: collapse; margin-top:20px; }
        th, td { padding:10px; border:1px solid #ddd; text-align:left; }
        th { background:#f0f0f0; }
        .empty { text-align:center; padding:20px; color:#777; margin-top:20px; }
    </style>
</head>
<body>
<div class="container">

    <h2>Liste des utilisateurs</h2>

    <div class="back">
        <a href="<%=request.getContextPath()%>/admin/dashboard.jsp">← Retour au dashboard</a>
    </div>

    <%
        List<User> users = (List<User>) request.getAttribute("users");
        if (users == null || users.isEmpty()) {
    %>
        <div class="empty">Aucun utilisateur trouvé</div>
    <%
        } else {
    %>
        <table>
            <tr>
                <th>ID</th>
                <th>Nom d'utilisateur</th>
                <th>Email</th>
                <th>Rôle</th>
                <th>Date inscription</th>
            </tr>
            <%
                for (User user : users) {
            %>
            <tr>
                <td><%= user.getId() %></td>
                <td><%= user.getUsername() %></td>
                <td><%= user.getEmail() %></td>
                <td><%= user.getRole() %></td>
                <td><%= user.getDateInscription() %></td>
            </tr>
            <%
                }
            %>
        </table>
    <%
        }
    %>

</div>
</body>
</html>
