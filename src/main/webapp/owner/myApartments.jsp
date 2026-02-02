<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*" %>
<%@ page session="true" %>

<%
    Integer ownerId = (Integer) session.getAttribute("userId");
    String role = (String) session.getAttribute("role");

    if (ownerId == null || !"OWNER".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // Récupération des messages
    String successMsg = (String) session.getAttribute("successMsg");
    String errorMsg = (String) session.getAttribute("errorMsg");

    // Supprimer les messages pour qu'ils n'apparaissent qu'une seule fois
    session.removeAttribute("successMsg");
    session.removeAttribute("errorMsg");

    // Connection Oracle
    String URL = "jdbc:oracle:thin:@//localhost:1521/XEPDB1";
    String USER = "LOCATION";
    String PASS = "location123";

    List<Map<String, Object>> apartments = new ArrayList<>();

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection conn = DriverManager.getConnection(URL, USER, PASS);

        String sql = "SELECT id, adresse, prix_par_mois, superficie, description, photos, statut, approved " +
                     "FROM Apartments WHERE owner_id = ? ORDER BY id DESC";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, ownerId);

        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Map<String, Object> apt = new HashMap<>();
            apt.put("id", rs.getInt("id"));
            apt.put("adresse", rs.getString("adresse"));
            apt.put("prix", rs.getDouble("prix_par_mois"));
            apt.put("superficie", rs.getDouble("superficie"));
            apt.put("description", rs.getString("description"));
            apt.put("photos", rs.getString("photos"));
            apt.put("statut", rs.getString("statut"));
            apt.put("approved", rs.getString("approved"));
            apartments.add(apt);
        }

        conn.close();

    } catch (Exception e) {
        e.printStackTrace();
        out.println("<p style='color:red;'>Erreur lors de la récupération des appartements : " + e.getMessage() + "</p>");
    }
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes Appartements</title>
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
            max-width: 1400px;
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

        /* Messages d'alerte */
        .alert {
            padding: 18px 25px;
            border-radius: 12px;
            margin-bottom: 25px;
            font-weight: 600;
            text-align: center;
            animation: slideDown 0.5s ease-out;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            background: white;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .alert-success {
            background: linear-gradient(135deg, #4CAF50 0%, #45a049 100%);
            color: white;
            border-left: 5px solid #2e7d32;
        }

        .alert-success::before {
            content: "✓";
            font-size: 1.5em;
            font-weight: bold;
        }

        .alert-error {
            background: linear-gradient(135deg, #f44336 0%, #e53935 100%);
            color: white;
            border-left: 5px solid #c62828;
        }

        .alert-error::before {
            content: "⚠";
            font-size: 1.5em;
            font-weight: bold;
        }

        .content-wrapper {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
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

        .empty-state h2 {
            color: #333;
            margin-bottom: 15px;
            font-size: 1.8em;
        }

        .empty-state p {
            color: #666;
            margin-bottom: 25px;
            font-size: 1.1em;
        }

        .add-apartment-btn {
            display: inline-block;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px 40px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            font-size: 1.1em;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }

        .add-apartment-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
        }

        /* Table styles */
        .table-container {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 600;
            font-size: 0.95em;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #e0e0e0;
            color: #333;
        }

        tr:hover {
            background: #f8f9ff;
        }

        tr:last-child td {
            border-bottom: none;
        }

        .apartment-image {
            max-width: 120px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease;
        }

        .apartment-image:hover {
            transform: scale(1.5);
            cursor: pointer;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.3);
            z-index: 10;
            position: relative;
        }

        .status-badge {
            padding: 6px 14px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.85em;
            text-transform: uppercase;
            display: inline-block;
        }

        .status-available {
            background: #e8f5e9;
            color: #2e7d32;
        }

        .status-occupied {
            background: #fff3e0;
            color: #e65100;
        }

        .status-other {
            background: #f5f5f5;
            color: #666;
        }

        .approval-badge {
            padding: 6px 14px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.85em;
            display: inline-block;
        }

        .approved {
            background: #4CAF50;
            color: white;
        }

        .pending {
            background: #FF9800;
            color: white;
        }

        .rejected {
            background: #f44336;
            color: white;
        }

        .id-cell {
            font-weight: 600;
            color: #667eea;
        }

        .price-cell {
            font-weight: 600;
            color: #2e7d32;
        }

        .description-cell {
            max-width: 250px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        @media (max-width: 768px) {
            .header {
                text-align: center;
            }

            .header-content h1 {
                font-size: 1.6em;
            }

            table {
                font-size: 0.85em;
            }

            th, td {
                padding: 10px 8px;
            }

            .apartment-image {
                max-width: 80px;
                height: 60px;
            }

            .description-cell {
                max-width: 150px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <div class="header-content">
            <h1>🏠 Mes appartements</h1>
            <p>Gérez et suivez vos biens immobiliers</p>
        </div>
        <a href="<%= request.getContextPath() %>/owner/dashboard.jsp" class="back-link">
            ← Retour au dashboard
        </a>
    </div>

    <!-- Messages de succès / erreur -->
    <%
        if (successMsg != null) {
    %>
        <div class="alert alert-success"><%= successMsg %></div>
    <%
        }
        if (errorMsg != null) {
    %>
        <div class="alert alert-error"><%= errorMsg %></div>
    <%
        }
    %>

    <div class="content-wrapper">
        <%
            if (apartments.isEmpty()) {
        %>
            <div class="empty-state">
                <div class="empty-state-icon">🏢</div>
                <h2>Aucun appartement</h2>
                <p>Vous n'avez pas encore ajouté d'appartement à votre portefeuille</p>
                <a href="<%= request.getContextPath() %>/owner/addApartment.jsp" class="add-apartment-btn">
                    ➕ Ajouter mon premier appartement
                </a>
            </div>
        <%
            } else {
        %>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Adresse</th>
                            <th>Prix (MRU)</th>
                            <th>Superficie (m²)</th>
                            <th>Description</th>
                            <th>Photo</th>
                            <th>Statut</th>
                            <th>Approbation</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (Map<String, Object> apt : apartments) {
                                String status = (String) apt.get("statut");
                                String approved = (String) apt.get("approved");
                                
                                String statusClass = "status-other";
                                if ("AVAILABLE".equalsIgnoreCase(status)) {
                                    statusClass = "status-available";
                                } else if ("OCCUPIED".equalsIgnoreCase(status)) {
                                    statusClass = "status-occupied";
                                }

                                String approvalClass = "pending";
                                String approvalText = "En attente";
                                if ("Y".equalsIgnoreCase(approved)) {
                                    approvalClass = "approved";
                                    approvalText = "Approuvé";
                                } else if ("N".equalsIgnoreCase(approved)) {
                                    approvalClass = "rejected";
                                    approvalText = "Rejeté";
                                }
                        %>
                        <tr>
                            <td class="id-cell">#<%= apt.get("id") %></td>
                            <td><%= apt.get("adresse") %></td>
                            <td class="price-cell"><%= String.format("%.0f", apt.get("prix")) %> MRU</td>
                            <td><%= String.format("%.0f", apt.get("superficie")) %> m²</td>
                            <td class="description-cell" title="<%= apt.get("description") %>">
                                <%= apt.get("description") != null ? apt.get("description") : "-" %>
                            </td>
                            <td>
                                <%
                                    String photo = (String) apt.get("photos");
                                    if (photo != null && !photo.isEmpty()) {
                                %>
                                <img src="<%= request.getContextPath() %>/uploads/<%= photo %>" 
                                     alt="Appartement" 
                                     class="apartment-image">
                                <%
                                    } else {
                                %>
                                <span style="color: #999;">📷 Aucune photo</span>
                                <%
                                    }
                                %>
                            </td>
                            <td>
                                <span class="status-badge <%= statusClass %>">
                                    <%= status != null ? status : "N/A" %>
                                </span>
                            </td>
                            <td>
                                <span class="approval-badge <%= approvalClass %>">
                                    <%= approvalText %>
                                </span>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        <%
            }
        %>
    </div>
</div>

</body>
</html>
