<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.locationapp.entity.Rental" %>

<%
    String role = (String) session.getAttribute("role");
    if (role == null || !"ADMIN".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    List<Rental> rentals = (List<Rental>) request.getAttribute("rentals");
%>

<!DOCTYPE html>
<html lang="fr" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Demandes de location - Immobilier Pro</title>

    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-color: #6366f1;
            --primary-dark: #4f46e5;
            --secondary-color: #8b5cf6;
            --success-color: #10b981;
            --danger-color: #ef4444;
            
            --bg-primary: #f8fafc;
            --bg-secondary: #ffffff;
            --text-primary: #0f172a;
            --text-secondary: #64748b;
            --border-color: #e2e8f0;
            
            --shadow-sm: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
            --shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
            --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        }

        [data-bs-theme="dark"] {
            --primary-color: #818cf8;
            --bg-primary: #0f172a;
            --bg-secondary: #1e293b;
            --text-primary: #f1f5f9;
            --text-secondary: #94a3b8;
            --border-color: #334155;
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
            padding: 2rem;
            min-height: 100vh;
        }

        /* Header */
        .header {
            max-width: 1400px;
            margin: 0 auto 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 1.5rem;
        }

        .header-left {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .header-icon {
            width: 50px;
            height: 50px;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.5rem;
        }

        h2 {
            font-size: 1.875rem;
            font-weight: 700;
            color: var(--text-primary);
            margin: 0;
        }

        .header-subtitle {
            font-size: 0.875rem;
            color: var(--text-secondary);
            margin-top: 0.25rem;
        }

        /* Action Buttons */
        .header-actions {
            display: flex;
            gap: 1rem;
            align-items: center;
        }

        .btn-back {
            padding: 0.75rem 1.25rem;
            background: var(--bg-secondary);
            color: var(--text-primary);
            border: 1px solid var(--border-color);
            border-radius: 0.75rem;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9375rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.2s ease;
        }

        .btn-back:hover {
            background: var(--bg-primary);
            border-color: var(--primary-color);
            transform: translateX(-4px);
        }

        .theme-toggle {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            border: 1px solid var(--border-color);
            background: var(--bg-secondary);
            color: var(--text-secondary);
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .theme-toggle:hover {
            background: var(--bg-primary);
            border-color: var(--primary-color);
        }

        /* Container */
        .container {
            max-width: 1400px;
            margin: 0 auto;
        }

        /* Card */
        .card {
            background: var(--bg-secondary);
            border: 1px solid var(--border-color);
            border-radius: 1.25rem;
            box-shadow: var(--shadow-md);
            overflow: hidden;
        }

        /* Table */
        .table-container {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background: var(--bg-primary);
            border-bottom: 2px solid var(--border-color);
        }

        th {
            padding: 1rem 1.5rem;
            font-weight: 600;
            font-size: 0.875rem;
            color: var(--text-secondary);
            text-transform: uppercase;
            letter-spacing: 0.05em;
            text-align: left;
        }

        th:last-child {
            text-align: center;
        }

        tbody tr {
            border-bottom: 1px solid var(--border-color);
            transition: background 0.2s ease;
        }

        tbody tr:hover {
            background: var(--bg-primary);
        }

        td {
            padding: 1.25rem 1.5rem;
            font-size: 0.9375rem;
            color: var(--text-primary);
        }

        td:last-child {
            text-align: center;
        }

        /* User Cell */
        .user-cell {
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 0.875rem;
            flex-shrink: 0;
        }

        .user-name {
            font-weight: 600;
            color: var(--text-primary);
        }

        /* Apartment Cell */
        .apartment-cell {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .apartment-icon {
            color: var(--primary-color);
            font-size: 1.125rem;
        }

        /* Date Cell */
        .date-cell {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            color: var(--text-secondary);
        }

        .date-cell i {
            color: var(--primary-color);
            font-size: 1rem;
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 0.5rem;
            justify-content: center;
        }

        button {
            padding: 0.625rem 1.25rem;
            border: none;
            border-radius: 0.75rem;
            cursor: pointer;
            font-weight: 600;
            font-size: 0.875rem;
            transition: all 0.2s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            font-family: 'Inter', sans-serif;
        }

        .ok {
            background: var(--success-color);
            color: white;
            box-shadow: 0 2px 8px rgba(16, 185, 129, 0.3);
        }

        .ok:hover {
            background: #059669;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.4);
        }

        .no {
            background: var(--danger-color);
            color: white;
            box-shadow: 0 2px 8px rgba(239, 68, 68, 0.3);
        }

        .no:hover {
            background: #dc2626;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.4);
        }

        button:active {
            transform: translateY(0);
        }

        /* Empty State */
        .empty {
            text-align: center;
            padding: 4rem 2rem;
        }

        .empty-icon {
            width: 100px;
            height: 100px;
            margin: 0 auto 1.5rem;
            background: var(--bg-primary);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text-secondary);
            font-size: 3rem;
        }

        .empty h3 {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 0.5rem;
        }

        .empty p {
            font-size: 1rem;
            color: var(--text-secondary);
        }

        /* Stats */
        .stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: var(--bg-secondary);
            border: 1px solid var(--border-color);
            border-radius: 1rem;
            padding: 1.5rem;
            box-shadow: var(--shadow-sm);
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }

        .stat-icon.pending {
            background: rgba(251, 191, 36, 0.1);
            color: #f59e0b;
        }

        .stat-content h4 {
            font-size: 0.875rem;
            font-weight: 500;
            color: var(--text-secondary);
            margin-bottom: 0.25rem;
        }

        .stat-content .stat-value {
            font-size: 1.75rem;
            font-weight: 700;
            color: var(--text-primary);
        }

        /* Responsive */
        @media (max-width: 992px) {
            body {
                padding: 1.5rem 1rem;
            }

            .header {
                flex-direction: column;
                align-items: flex-start;
            }

            .table-container {
                border-radius: 1rem;
            }

            table {
                font-size: 0.875rem;
            }

            th, td {
                padding: 0.875rem 1rem;
            }

            .action-buttons {
                flex-direction: column;
            }

            button {
                width: 100%;
            }
        }

        @media (max-width: 576px) {
            h2 {
                font-size: 1.5rem;
            }

            .user-cell {
                flex-direction: column;
                align-items: flex-start;
            }

            .stats {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>
    <!-- Header -->
    <div class="header">
        <div class="header-left">
            <div class="header-icon">
                <i class="bi bi-clipboard-check"></i>
            </div>
            <div>
                <h2>Demandes de location</h2>
                <div class="header-subtitle">Gérez les demandes en attente de validation</div>
            </div>
        </div>
        <div class="header-actions">
            <button class="theme-toggle" id="themeToggle">
                <i class="bi bi-moon-stars-fill"></i>
            </button>
            <a href="<%= request.getContextPath() %>/admin/dashboard" class="btn-back">
                <i class="bi bi-arrow-left"></i>
                Retour au dashboard
            </a>
        </div>
    </div>

    <div class="container">
        <% if (rentals == null || rentals.isEmpty()) { %>
            <div class="card">
                <div class="empty">
                    <div class="empty-icon">
                        <i class="bi bi-inbox"></i>
                    </div>
                    <h3>Aucune demande en attente</h3>
                    <p>Il n'y a actuellement aucune demande de location à traiter.</p>
                </div>
            </div>
        <% } else { %>
            <!-- Stats -->
            <div class="stats">
                <div class="stat-card">
                    <div class="stat-icon pending">
                        <i class="bi bi-clock-history"></i>
                    </div>
                    <div class="stat-content">
                        <h4>Demandes en attente</h4>
                        <div class="stat-value"><%= rentals.size() %></div>
                    </div>
                </div>
            </div>

            <!-- Table -->
            <div class="card">
                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>Utilisateur</th>
                                <th>Appartement</th>
                                <th>Date de début</th>
                                <th>Date de fin</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Rental r : rentals) { %>
                            <tr>
                                <td>
                                    <div class="user-cell">
                                        <div class="user-avatar">
                                            <%= r.getUsername().substring(0, 1).toUpperCase() %>
                                        </div>
                                        <span class="user-name"><%= r.getUsername() %></span>
                                    </div>
                                </td>
                                <td>
                                    <div class="apartment-cell">
                                        <i class="bi bi-house-door-fill apartment-icon"></i>
                                        <span><%= r.getAdresse() %></span>
                                    </div>
                                </td>
                                <td>
                                    <div class="date-cell">
                                        <i class="bi bi-calendar-event"></i>
                                        <span><%= r.getDateDebut() %></span>
                                    </div>
                                </td>
                                <td>
                                    <div class="date-cell">
                                        <i class="bi bi-calendar-check"></i>
                                        <span><%= r.getDateFin() %></span>
                                    </div>
                                </td>
                                <td>
                                    <form method="post"
                                          action="<%= request.getContextPath() %>/validateRental"
                                          style="display:inline">

                                        <input type="hidden" name="rentalId" value="<%= r.getId() %>">

                                        <div class="action-buttons">
                                            <button type="submit"
                                                    name="action"
                                                    value="accept"
                                                    class="ok">
                                                <i class="bi bi-check-circle-fill"></i>
                                                Confirmer
                                            </button>

                                            <button type="submit"
                                                    name="action"
                                                    value="refuse"
                                                    class="no">
                                                <i class="bi bi-x-circle-fill"></i>
                                                Refuser
                                            </button>
                                        </div>
                                    </form>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        <% } %>
    </div>

    <script>
        // Theme Toggle
        var themeToggle = document.getElementById('themeToggle');
        var html = document.documentElement;
        var savedTheme = localStorage.getItem('theme') || 'light';

        html.setAttribute('data-bs-theme', savedTheme);
        updateThemeIcon(savedTheme);

        themeToggle.addEventListener('click', function() {
            var currentTheme = html.getAttribute('data-bs-theme');
            var newTheme = currentTheme === 'dark' ? 'light' : 'dark';
            html.setAttribute('data-bs-theme', newTheme);
            localStorage.setItem('theme', newTheme);
            updateThemeIcon(newTheme);
        });

        function updateThemeIcon(theme) {
            if (theme === 'dark') {
                themeToggle.innerHTML = '<i class="bi bi-sun-fill"></i>';
            } else {
                themeToggle.innerHTML = '<i class="bi bi-moon-stars-fill"></i>';
            }
        }

        // Confirmation on action
        var actionButtons = document.querySelectorAll('button[name="action"]');
        actionButtons.forEach(function(button) {
            button.addEventListener('click', function(e) {
                var action = this.value;
                var message = action === 'accept' 
                    ? 'Êtes-vous sûr de vouloir confirmer cette demande ?' 
                    : 'Êtes-vous sûr de vouloir refuser cette demande ?';
                
                if (!confirm(message)) {
                    e.preventDefault();
                }
            });
        });
    </script>
</body>
</html>
