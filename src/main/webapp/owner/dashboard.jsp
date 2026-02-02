<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");
    Integer ownerId = (Integer) session.getAttribute("userId");

    if (username == null || !"OWNER".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // Récupération des messages de session
    String successMsg = (String) session.getAttribute("successMsg");
    String errorMsg = (String) session.getAttribute("errorMsg");

    // On supprime les messages pour qu'ils n'apparaissent qu'une seule fois
    session.removeAttribute("successMsg");
    session.removeAttribute("errorMsg");

    // Pagination
    int currentPage = 1;
    int recordsPerPage = 5;
    
    if (request.getParameter("page") != null) {
        currentPage = Integer.parseInt(request.getParameter("page"));
    }
    
    int start = (currentPage - 1) * recordsPerPage;

    // Statistiques
    int totalApartments = 0;
    int activeRentals = 0;
    double monthlyRevenue = 0.0;
    int totalPages = 0;
    
    List<Map<String, Object>> recentApartments = new ArrayList<>();

    String URL = "jdbc:oracle:thin:@//localhost:1521/XEPDB1";
    String USER = "LOCATION";
    String PASS = "location123";

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection conn = DriverManager.getConnection(URL, USER, PASS);

        // Compter total appartements
        String countSql = "SELECT COUNT(*) as total FROM Apartments WHERE owner_id = ?";
        PreparedStatement countPs = conn.prepareStatement(countSql);
        countPs.setInt(1, ownerId);
        ResultSet countRs = countPs.executeQuery();
        if (countRs.next()) {
            totalApartments = countRs.getInt("total");
        }
        totalPages = (int) Math.ceil(totalApartments * 1.0 / recordsPerPage);

        // Récupérer appartements avec pagination
        String sql = "SELECT * FROM ( " +
                     "  SELECT a.*, ROW_NUMBER() OVER (ORDER BY id DESC) as rnum " +
                     "  FROM Apartments a WHERE owner_id = ? " +
                     ") WHERE rnum > ? AND rnum <= ?";
        
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, ownerId);
        ps.setInt(2, start);
        ps.setInt(3, start + recordsPerPage);
        
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Map<String, Object> apt = new HashMap<>();
            apt.put("id", rs.getInt("id"));
            apt.put("adresse", rs.getString("adresse"));
            apt.put("prix", rs.getDouble("prix_par_mois"));
            apt.put("statut", rs.getString("statut"));
            apt.put("approved", rs.getString("approved"));
            apt.put("photos", rs.getString("photos"));
            recentApartments.add(apt);
        }

        // Compter locataires actifs
        String rentalSql = "SELECT COUNT(*) as active FROM Rentals r " +
                          "JOIN Apartments a ON r.apartment_id = a.id " +
                          "WHERE a.owner_id = ? AND r.statut_paiement = 'valide'";
        PreparedStatement rentalPs = conn.prepareStatement(rentalSql);
        rentalPs.setInt(1, ownerId);
        ResultSet rentalRs = rentalPs.executeQuery();
        if (rentalRs.next()) {
            activeRentals = rentalRs.getInt("active");
        }

        // Calculer revenus du mois
        String revenueSql = "SELECT SUM(montant_total) as revenue FROM Rentals r " +
                           "JOIN Apartments a ON r.apartment_id = a.id " +
                           "WHERE a.owner_id = ? AND r.statut_paiement = 'valide' " +
                           "AND EXTRACT(MONTH FROM r.date_debut) = EXTRACT(MONTH FROM SYSDATE) " +
                           "AND EXTRACT(YEAR FROM r.date_debut) = EXTRACT(YEAR FROM SYSDATE)";
        PreparedStatement revenuePs = conn.prepareStatement(revenueSql);
        revenuePs.setInt(1, ownerId);
        ResultSet revenueRs = revenuePs.executeQuery();
        if (revenueRs.next()) {
            monthlyRevenue = revenueRs.getDouble("revenue");
        }

        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Propriétaire</title>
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
            max-width: 1200px;
            margin: 0 auto;
        }

        .header {
            background: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .header h1 {
            color: #667eea;
            font-size: 2.5em;
            margin-bottom: 10px;
        }

        .header p {
            color: #666;
            font-size: 1.2em;
        }

        .username {
            color: #764ba2;
            font-weight: bold;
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

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            margin-bottom: 30px;
        }

        .card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            text-decoration: none;
            color: inherit;
            display: block;
            position: relative;
            overflow: hidden;
        }

        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, #667eea, #764ba2);
        }

        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.3);
        }

        .card-icon {
            font-size: 3em;
            margin-bottom: 15px;
            display: block;
        }

        .card-title {
            font-size: 1.5em;
            color: #333;
            margin-bottom: 10px;
            font-weight: 600;
        }

        .card-description {
            color: #666;
            font-size: 0.95em;
            line-height: 1.5;
        }

        .card-add {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .card-add .card-title,
        .card-add .card-description {
            color: white;
        }

        .card-apartments {
            border-left: 5px solid #4CAF50;
        }

        .card-rentals {
            border-left: 5px solid #FF9800;
        }

        .logout-section {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            text-align: center;
        }

        .logout-btn {
            display: inline-block;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 15px 40px;
            border-radius: 50px;
            text-decoration: none;
            font-size: 1.1em;
            font-weight: 600;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            box-shadow: 0 5px 15px rgba(245, 87, 108, 0.3);
        }

        .logout-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 25px rgba(245, 87, 108, 0.4);
        }

        .stats-bar {
            background: rgba(255, 255, 255, 0.2);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 30px;
            backdrop-filter: blur(10px);
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
            gap: 20px;
        }

        .stat-item {
            text-align: center;
            color: white;
        }

        .stat-number {
            font-size: 2.5em;
            font-weight: bold;
            display: block;
        }

        .stat-label {
            font-size: 0.9em;
            opacity: 0.9;
        }

        /* Recent Apartments Section */
        .recent-section {
            background: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .recent-section h2 {
            color: #333;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .apartment-list {
            display: grid;
            gap: 15px;
        }

        .apartment-item {
            display: grid;
            grid-template-columns: 100px 1fr auto;
            gap: 15px;
            padding: 15px;
            background: #f8f9ff;
            border-radius: 10px;
            border-left: 4px solid #667eea;
            transition: all 0.3s ease;
        }

        .apartment-item:hover {
            transform: translateX(5px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }

        .apartment-image {
            width: 100px;
            height: 70px;
            object-fit: cover;
            border-radius: 8px;
        }

        .apartment-info {
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .apartment-address {
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }

        .apartment-price {
            color: #2e7d32;
            font-weight: 600;
        }

        .apartment-status {
            display: flex;
            flex-direction: column;
            gap: 5px;
            align-items: flex-end;
            justify-content: center;
        }

        .status-badge {
            padding: 5px 12px;
            border-radius: 15px;
            font-size: 0.75em;
            font-weight: 600;
            text-transform: uppercase;
        }

        .status-available {
            background: #e8f5e9;
            color: #2e7d32;
        }

        .status-occupied {
            background: #fff3e0;
            color: #e65100;
        }

        .approved {
            background: #4CAF50;
            color: white;
        }

        .pending {
            background: #FF9800;
            color: white;
        }

        /* Pagination */
        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-top: 20px;
        }

        .pagination a,
        .pagination span {
            padding: 10px 15px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .pagination a {
            background: #f0f2f5;
            color: #667eea;
        }

        .pagination a:hover {
            background: #667eea;
            color: white;
            transform: translateY(-2px);
        }

        .pagination .current {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .pagination .disabled {
            background: #f0f2f5;
            color: #ccc;
            cursor: not-allowed;
        }

        .no-data {
            text-align: center;
            padding: 40px;
            color: #666;
        }

        @media (max-width: 768px) {
            .header h1 {
                font-size: 1.8em;
            }

            .dashboard-grid {
                grid-template-columns: 1fr;
            }

            .stats-bar {
                flex-direction: column;
            }

            .alert {
                font-size: 0.9em;
                padding: 15px 20px;
            }

            .apartment-item {
                grid-template-columns: 1fr;
                text-align: center;
            }

            .apartment-status {
                align-items: center;
            }
        }
    </style>
</head>
<body>

    <div class="container">
        <!-- Header -->
        <div class="header">
            <h1>Bienvenue <span class="username"><%= username %></span></h1>
            <p>Espace Propriétaire - Gérez vos biens immobiliers</p>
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

        <!-- Stats Bar -->
        <div class="stats-bar">
            <div class="stat-item">
                <span class="stat-number"><%= totalApartments %></span>
                <span class="stat-label">Appartements</span>
            </div>
            <div class="stat-item">
                <span class="stat-number"><%= activeRentals %></span>
                <span class="stat-label">Locataires actifs</span>
            </div>
            <div class="stat-item">
                <span class="stat-number"><%= String.format("%.0f", monthlyRevenue) %></span>
                <span class="stat-label">Revenus du mois (MRU)</span>
            </div>
        </div>

        <!-- Dashboard Grid -->
        <div class="dashboard-grid">
            <!-- Add Apartment Card -->
            <a href="<%= request.getContextPath() %>/owner/addApartment.jsp" class="card card-add">
                <span class="card-icon">➕</span>
                <div class="card-title">Ajouter un appartement</div>
                <div class="card-description">
                    Enregistrez un nouveau bien immobilier dans votre portefeuille
                </div>
            </a>

            <!-- My Apartments Card -->
            <a href="<%= request.getContextPath() %>/owner/myApartments.jsp" class="card card-apartments">
                <span class="card-icon">🏠</span>
                <div class="card-title">Mes appartements</div>
                <div class="card-description">
                    Consultez et gérez tous vos biens immobiliers
                </div>
            </a>

            <!-- Rentals Card -->
            <a href="<%= request.getContextPath() %>/owner/myRentals.jsp" class="card card-rentals">
                <span class="card-icon">💰</span>
                <div class="card-title">Les loyers</div>
                <div class="card-description">
                    Suivez vos revenus locatifs et les paiements
                </div>
            </a>
        </div>

        <!-- Recent Apartments Section -->
        <div class="recent-section">
            <h2>🏠 Mes appartements récents</h2>
            
            <% if (recentApartments.isEmpty()) { %>
                <div class="no-data">
                    <p>Aucun appartement trouvé. Commencez par en ajouter un !</p>
                </div>
            <% } else { %>
                <div class="apartment-list">
                    <% for (Map<String, Object> apt : recentApartments) {
                        String status = (String) apt.get("statut");
                        String approved = (String) apt.get("approved");
                        String statusClass = "AVAILABLE".equalsIgnoreCase(status) ? "status-available" : "status-occupied";
                        String approvalClass = "Y".equalsIgnoreCase(approved) ? "approved" : "pending";
                        String approvalText = "Y".equalsIgnoreCase(approved) ? "Approuvé" : "En attente";
                    %>
                    <div class="apartment-item">
                        <% 
                            String photo = (String) apt.get("photos");
                            if (photo != null && !photo.isEmpty()) {
                        %>
                        <img src="<%= request.getContextPath() %>/uploads/<%= photo %>" 
                             alt="Appartement" 
                             class="apartment-image">
                        <% } else { %>
                        <div class="apartment-image" style="background: #e0e0e0; display: flex; align-items: center; justify-content: center; color: #999;">
                            📷
                        </div>
                        <% } %>
                        
                        <div class="apartment-info">
                            <div class="apartment-address">#<%= apt.get("id") %> - <%= apt.get("adresse") %></div>
                            <div class="apartment-price"><%= String.format("%.0f", apt.get("prix")) %> MRU/mois</div>
                        </div>
                        
                        <div class="apartment-status">
                            <span class="status-badge <%= statusClass %>"><%= status %></span>
                            <span class="status-badge <%= approvalClass %>"><%= approvalText %></span>
                        </div>
                    </div>
                    <% } %>
                </div>
                
                <!-- Pagination -->
                <% if (totalPages > 1) { %>
                <div class="pagination">
                    <% if (currentPage > 1) { %>
                        <a href="?page=<%= currentPage - 1 %>">← Précédent</a>
                    <% } else { %>
                        <span class="disabled">← Précédent</span>
                    <% } %>
                    
                    <% for (int i = 1; i <= totalPages; i++) { %>
                        <% if (i == currentPage) { %>
                            <span class="current"><%= i %></span>
                        <% } else { %>
                            <a href="?page=<%= i %>"><%= i %></a>
                        <% } %>
                    <% } %>
                    
                    <% if (currentPage < totalPages) { %>
                        <a href="?page=<%= currentPage + 1 %>">Suivant →</a>
                    <% } else { %>
                        <span class="disabled">Suivant →</span>
                    <% } %>
                </div>
                <% } %>
            <% } %>
        </div>

        <!-- Logout Section -->
        <div class="logout-section">
            <a href="<%= request.getContextPath() %>/logout" class="logout-btn">
                🚪 Déconnexion
            </a>
        </div>
    </div>

</body>
</html>
