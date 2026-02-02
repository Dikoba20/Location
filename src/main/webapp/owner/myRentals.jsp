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

    List<Map<String, Object>> rentals = new ArrayList<>();
    double totalRevenue = 0.0;
    int totalRentals = 0;
    int paidRentals = 0;

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection conn = DriverManager.getConnection(
            "jdbc:oracle:thin:@//localhost:1521/XEPDB1", "LOCATION", "location123");

        String sql = "SELECT r.id AS rental_id, r.date_debut, r.date_fin, r.montant_total, r.statut_paiement," +
                     " a.adresse, a.prix_par_mois, u.username AS tenant_name " +
                     "FROM Rentals r " +
                     "JOIN Apartments a ON r.apartment_id = a.id " +
                     "JOIN Users u ON r.tenant_id = u.id " +
                     "WHERE a.owner_id = ? " +
                     "ORDER BY r.id DESC";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, ownerId);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Map<String, Object> rent = new HashMap<>();
            rent.put("rental_id", rs.getInt("rental_id"));
            rent.put("date_debut", rs.getDate("date_debut"));
            rent.put("date_fin", rs.getDate("date_fin"));
            rent.put("montant_total", rs.getDouble("montant_total"));
            rent.put("statut_paiement", rs.getString("statut_paiement"));
            rent.put("adresse", rs.getString("adresse"));
            rent.put("prix_par_mois", rs.getDouble("prix_par_mois"));
            rent.put("tenant_name", rs.getString("tenant_name"));
            rentals.add(rent);
            
            totalRevenue += rs.getDouble("montant_total");
            totalRentals++;
            if ("valide".equalsIgnoreCase(rs.getString("statut_paiement"))) {
                paidRentals++;
            }
        }

        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<p style='color:red;'>Erreur lors de la récupération des loyers : " + e.getMessage() + "</p>");
    }
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes loyers</title>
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

        /* Stats Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
        }

        .stat-card.revenue::before {
            background: linear-gradient(90deg, #4CAF50, #45a049);
        }

        .stat-card.total::before {
            background: linear-gradient(90deg, #667eea, #764ba2);
        }

        .stat-card.paid::before {
            background: linear-gradient(90deg, #FF9800, #F57C00);
        }

        .stat-icon {
            font-size: 2.5em;
            margin-bottom: 10px;
            display: block;
        }

        .stat-label {
            color: #666;
            font-size: 0.9em;
            margin-bottom: 5px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .stat-value {
            color: #333;
            font-size: 2em;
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

        .id-cell {
            font-weight: 600;
            color: #667eea;
        }

        .amount-cell {
            font-weight: 600;
            color: #2e7d32;
            font-size: 1.05em;
        }

        .status-badge {
            padding: 6px 14px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.85em;
            text-transform: uppercase;
            display: inline-block;
        }

        .paid {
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

        .apartment-info {
            font-weight: 500;
        }

        .monthly-price {
            color: #666;
            font-size: 0.85em;
            display: block;
            margin-top: 3px;
        }

        .tenant-name {
            font-weight: 500;
            color: #333;
        }

        @media (max-width: 768px) {
            .header {
                text-align: center;
            }

            .header-content h1 {
                font-size: 1.6em;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            table {
                font-size: 0.85em;
            }

            th, td {
                padding: 10px 8px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <div class="header-content">
            <h1>💰 Mes loyers</h1>
            <p>Suivez vos revenus locatifs et paiements</p>
        </div>
        <a href="<%= request.getContextPath() %>/owner/dashboard.jsp" class="back-link">
            ← Retour au dashboard
        </a>
    </div>

    <!-- Stats Cards -->
    <% if (!rentals.isEmpty()) { %>
    <div class="stats-grid">
        <div class="stat-card revenue">
            <span class="stat-icon">💵</span>
            <div class="stat-label">Revenus totaux</div>
            <div class="stat-value"><%= String.format("%.0f", totalRevenue) %> MRU</div>
        </div>
        <div class="stat-card total">
            <span class="stat-icon">📊</span>
            <div class="stat-label">Total locations</div>
            <div class="stat-value"><%= totalRentals %></div>
        </div>
        <div class="stat-card paid">
            <span class="stat-icon">✓</span>
            <div class="stat-label">Paiements validés</div>
            <div class="stat-value"><%= paidRentals %> / <%= totalRentals %></div>
        </div>
    </div>
    <% } %>

    <div class="content-wrapper">
        <%
            if (rentals.isEmpty()) {
        %>
            <div class="empty-state">
                <div class="empty-state-icon">💰</div>
                <h2>Aucun loyer</h2>
                <p>Vous n'avez pas encore de locations actives</p>
            </div>
        <%
            } else {
        %>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Appartement</th>
                            <th>Locataire</th>
                            <th>Date début</th>
                            <th>Date fin</th>
                            <th>Montant total</th>
                            <th>Statut</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (Map<String, Object> rent : rentals) {
                                String statut = (String) rent.get("statut_paiement");
                                String statusClass = "pending";
                                String statusText = statut;
                                
                                if ("valide".equalsIgnoreCase(statut)) {
                                    statusClass = "paid";
                                    statusText = "Payé";
                                } else if ("en_attente".equalsIgnoreCase(statut)) {
                                    statusClass = "pending";
                                    statusText = "En attente";
                                } else if ("rejete".equalsIgnoreCase(statut)) {
                                    statusClass = "rejected";
                                    statusText = "Rejeté";
                                }
                        %>
                        <tr>
                            <td class="id-cell">#<%= rent.get("rental_id") %></td>
                            <td>
                                <div class="apartment-info"><%= rent.get("adresse") %></div>
                                <span class="monthly-price"><%= String.format("%.0f", rent.get("prix_par_mois")) %> MRU/mois</span>
                            </td>
                            <td class="tenant-name">👤 <%= rent.get("tenant_name") %></td>
                            <td><%= rent.get("date_debut") %></td>
                            <td><%= rent.get("date_fin") %></td>
                            <td class="amount-cell"><%= String.format("%.0f", rent.get("montant_total")) %> MRU</td>
                            <td>
                                <span class="status-badge <%= statusClass %>">
                                    <%= statusText %>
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
