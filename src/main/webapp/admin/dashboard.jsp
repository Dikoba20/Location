<%@ page contentType="text/html; charset=UTF-8" %>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !"ADMIN".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="fr" data-bs-theme="light">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Dashboard Administrateur - Immobilier Pro</title>

    <!-- Bootstrap 5.3 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    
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
            --warning-color: #f59e0b;
            --danger-color: #ef4444;
            --info-color: #3b82f6;
            
            --sidebar-bg: #ffffff;
            --sidebar-width: 260px;
            --topbar-height: 70px;
            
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
            --sidebar-bg: #1e293b;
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
            background-color: var(--bg-primary);
            color: var(--text-primary);
            overflow-x: hidden;
        }

        /* ========== SIDEBAR ========== */
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: var(--sidebar-width);
            background: var(--sidebar-bg);
            border-right: 1px solid var(--border-color);
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            z-index: 1000;
            overflow-y: auto;
        }

        .sidebar::-webkit-scrollbar {
            width: 6px;
        }

        .sidebar::-webkit-scrollbar-thumb {
            background: var(--border-color);
            border-radius: 10px;
        }

        .sidebar-header {
            padding: 1.5rem 1.25rem;
            border-bottom: 1px solid var(--border-color);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .sidebar-logo {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.25rem;
            font-weight: 700;
        }

        .sidebar-title {
            font-size: 1.125rem;
            font-weight: 700;
            color: var(--text-primary);
        }

        .sidebar-nav {
            padding: 1.5rem 0.75rem;
        }

        .nav-section-title {
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--text-secondary);
            padding: 0 0.75rem;
            margin-bottom: 0.5rem;
        }

        .nav-item {
            margin-bottom: 0.25rem;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            padding: 0.75rem;
            border-radius: 0.75rem;
            color: var(--text-secondary);
            text-decoration: none;
            font-weight: 500;
            font-size: 0.9375rem;
            transition: all 0.2s ease;
            position: relative;
        }

        .nav-link:hover {
            background: var(--bg-primary);
            color: var(--text-primary);
        }

        .nav-link.active {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-dark));
            color: white;
            box-shadow: 0 4px 12px rgba(99, 102, 241, 0.3);
        }

        .nav-link.active:hover {
            color: white;
        }

        .nav-link i {
            font-size: 1.125rem;
            width: 20px;
            text-align: center;
        }

        .nav-divider {
            height: 1px;
            background: var(--border-color);
            margin: 1rem 0.75rem;
        }

        /* ========== MAIN CONTENT ========== */
        .main-content {
            margin-left: var(--sidebar-width);
            min-height: 100vh;
            transition: margin-left 0.3s ease;
        }

        /* ========== TOPBAR ========== */
        .topbar {
            height: var(--topbar-height);
            background: var(--bg-secondary);
            border-bottom: 1px solid var(--border-color);
            padding: 0 2rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .topbar-left h1 {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--text-primary);
            margin: 0;
        }

        .topbar-subtitle {
            font-size: 0.875rem;
            color: var(--text-secondary);
            margin-top: 0.25rem;
        }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .topbar-btn {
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
            position: relative;
        }

        .topbar-btn:hover {
            background: var(--bg-primary);
            color: var(--text-primary);
            border-color: var(--primary-color);
        }

        .topbar-btn .badge {
            position: absolute;
            top: -5px;
            right: -5px;
            background: var(--danger-color);
            color: white;
            font-size: 0.65rem;
            padding: 0.25rem 0.4rem;
            border-radius: 50px;
            font-weight: 600;
        }

        .user-menu {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            padding: 0.5rem 1rem;
            border-radius: 10px;
            border: 1px solid var(--border-color);
            background: var(--bg-secondary);
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .user-menu:hover {
            border-color: var(--primary-color);
            background: var(--bg-primary);
        }

        .user-avatar {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 0.875rem;
        }

        .user-info {
            display: flex;
            flex-direction: column;
        }

        .user-name {
            font-size: 0.875rem;
            font-weight: 600;
            color: var(--text-primary);
            line-height: 1.2;
        }

        .user-role {
            font-size: 0.75rem;
            color: var(--text-secondary);
        }

        /* ========== CONTENT AREA ========== */
        .content-area {
            padding: 2rem;
        }

        /* ========== STATS CARDS ========== */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: var(--bg-secondary);
            border: 1px solid var(--border-color);
            border-radius: 1rem;
            padding: 1.5rem;
            transition: all 0.3s ease;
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
            background: linear-gradient(90deg, var(--card-gradient-from), var(--card-gradient-to));
        }

        .stat-card:hover {
            transform: translateY(-4px);
            box-shadow: var(--shadow-lg);
            border-color: var(--card-gradient-from);
        }

        .stat-card.primary {
            --card-gradient-from: #6366f1;
            --card-gradient-to: #8b5cf6;
        }

        .stat-card.success {
            --card-gradient-from: #10b981;
            --card-gradient-to: #14b8a6;
        }

        .stat-card.warning {
            --card-gradient-from: #f59e0b;
            --card-gradient-to: #f97316;
        }

        .stat-card.info {
            --card-gradient-from: #3b82f6;
            --card-gradient-to: #6366f1;
        }

        .stat-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1rem;
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            background: linear-gradient(135deg, var(--card-gradient-from), var(--card-gradient-to));
            color: white;
        }

        .stat-trend {
            display: flex;
            align-items: center;
            gap: 0.25rem;
            font-size: 0.75rem;
            font-weight: 600;
            padding: 0.25rem 0.5rem;
            border-radius: 6px;
        }

        .stat-trend.up {
            background: rgba(16, 185, 129, 0.1);
            color: var(--success-color);
        }

        .stat-trend.down {
            background: rgba(239, 68, 68, 0.1);
            color: var(--danger-color);
        }

        .stat-title {
            font-size: 0.875rem;
            font-weight: 500;
            color: var(--text-secondary);
            margin-bottom: 0.5rem;
        }

        .stat-value {
            font-size: 2rem;
            font-weight: 700;
            color: var(--text-primary);
            line-height: 1;
            margin-bottom: 0.75rem;
        }

        .stat-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding-top: 0.75rem;
            border-top: 1px solid var(--border-color);
        }

        .stat-link {
            font-size: 0.875rem;
            font-weight: 500;
            color: var(--card-gradient-from);
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 0.25rem;
            transition: gap 0.2s ease;
        }

        .stat-link:hover {
            gap: 0.5rem;
        }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 992px) {
            .sidebar {
                transform: translateX(-100%);
            }

            .sidebar.show {
                transform: translateX(0);
            }

            .main-content {
                margin-left: 0;
            }

            .topbar {
                padding: 0 1rem;
            }

            .content-area {
                padding: 1.5rem;
            }

            .user-info {
                display: none;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 576px) {
            .topbar-left h1 {
                font-size: 1.25rem;
            }

            .topbar-subtitle {
                display: none;
            }

            .stat-value {
                font-size: 1.5rem;
            }
        }

        /* ========== MOBILE OVERLAY ========== */
        .sidebar-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 999;
            display: none;
        }

        .sidebar-overlay.show {
            display: block;
        }

        /* ========== TABLE STYLES ========== */
        .table tbody tr:hover {
            background: var(--bg-primary) !important;
        }

        .page-link:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .page-item.active .page-link:hover {
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

    <!-- Sidebar Overlay (Mobile) -->
    <div class="sidebar-overlay" id="sidebarOverlay"></div>

    <!-- Sidebar -->
    <aside class="sidebar" id="sidebar">
        <div class="sidebar-header">
            <div class="sidebar-logo">
                <i class="bi bi-building"></i>
            </div>
            <div>
                <div class="sidebar-title">Immobilier Pro</div>
            </div>
        </div>

        <nav class="sidebar-nav">
            <div class="nav-section-title">Menu Principal</div>
            
            <div class="nav-item">
                <a class="nav-link active" href="<%= request.getContextPath() %>/admin/dashboard">
                    <i class="bi bi-grid-fill"></i>
                    <span>Dashboard</span>
                </a>
            </div>

            <div class="nav-item">
                <a class="nav-link" href="<%= request.getContextPath() %>/admin/rentals">
                    <i class="bi bi-house-door-fill"></i>
                    <span>Demandes de location</span>
                </a>
            </div>

            <div class="nav-item">
                <a class="nav-link" href="<%= request.getContextPath() %>/admin/apartments">
                    <i class="bi bi-building-fill"></i>
                    <span>Appartements</span>
                </a>
            </div>

            <div class="nav-divider"></div>

            <div class="nav-section-title">Gestion</div>

            <div class="nav-item">
                <a class="nav-link" href="<%= request.getContextPath() %>/admin/users">
                    <i class="bi bi-people-fill"></i>
                    <span>Locataires</span>
                </a>
            </div>

            <div class="nav-item">
                <a class="nav-link" href="<%= request.getContextPath() %>/admin/payments">
                    <i class="bi bi-credit-card-fill"></i>
                    <span>Paiements</span>
                </a>
            </div>

            <div class="nav-divider"></div>

            <div class="nav-item">
                <a class="nav-link" href="<%= request.getContextPath() %>/logout" style="color: var(--danger-color);">
                    <i class="bi bi-box-arrow-right"></i>
                    <span>Déconnexion</span>
                </a>
            </div>
        </nav>
    </aside>

    <!-- Main Content -->
    <div class="main-content">
        <!-- Topbar -->
        <header class="topbar">
            <div class="topbar-left">
                <button class="topbar-btn d-lg-none" id="menuToggle">
                    <i class="bi bi-list fs-5"></i>
                </button>
                <div class="d-none d-lg-block">
                    <h1>Tableau de bord</h1>
                    <div class="topbar-subtitle">Vue d'ensemble de votre activité</div>
                </div>
            </div>

            <div class="topbar-right">
                <!-- Theme Toggle -->
                <button class="topbar-btn" id="themeToggle" title="Changer le thème">
                    <i class="bi bi-moon-stars-fill"></i>
                </button>

                <!-- Notifications -->
                <div class="dropdown">
                    <button class="topbar-btn" data-bs-toggle="dropdown">
                        <i class="bi bi-bell-fill"></i>
                        <span class="badge">3</span>
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end shadow-lg" style="min-width: 300px;">
                        <li class="px-3 py-2 border-bottom">
                            <strong>Notifications</strong>
                        </li>
                        <li><a class="dropdown-item py-2" href="#">
                            <i class="bi bi-house-fill text-primary me-2"></i>
                            Nouvelle demande #45
                        </a></li>
                        <li><a class="dropdown-item py-2" href="#">
                            <i class="bi bi-credit-card text-warning me-2"></i>
                            Paiement en attente
                        </a></li>
                        <li><a class="dropdown-item py-2" href="#">
                            <i class="bi bi-person-plus text-info me-2"></i>
                            Nouvel utilisateur inscrit
                        </a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item text-center text-primary" href="#">Voir toutes</a></li>
                    </ul>
                </div>

                <!-- User Menu -->
                <div class="dropdown">
                    <div class="user-menu" data-bs-toggle="dropdown">
                        <div class="user-avatar">A</div>
                        <div class="user-info">
                            <div class="user-name">Admin</div>
                            <div class="user-role">Administrateur</div>
                        </div>
                        <i class="bi bi-chevron-down" style="color: var(--text-secondary); font-size: 0.75rem;"></i>
                    </div>
                    <ul class="dropdown-menu dropdown-menu-end shadow-lg">
                        <li><a class="dropdown-item" href="#">
                            <i class="bi bi-person-circle me-2"></i> Profil
                        </a></li>
                        <li><a class="dropdown-item" href="#">
                            <i class="bi bi-gear me-2"></i> Paramètres
                        </a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item text-danger" href="<%= request.getContextPath() %>/logout">
                            <i class="bi bi-box-arrow-right me-2"></i> Déconnexion
                        </a></li>
                    </ul>
                </div>
            </div>
        </header>

        <!-- Content Area -->
        <div class="content-area">
            <!-- Stats Grid -->
            <div class="stats-grid">
                <!-- Card 1 -->
                <div class="stat-card primary">
                    <div class="stat-header">
                        <div class="stat-icon">
                            <i class="bi bi-clock-history"></i>
                        </div>
                        <div class="stat-trend up">
                            <i class="bi bi-arrow-up"></i>
                            +12%
                        </div>
                    </div>
                    <div class="stat-title">Demandes en attente</div>
                    <div class="stat-value">5</div>
                    <div class="stat-footer">
                        <a href="<%= request.getContextPath() %>/admin/rentals" class="stat-link">
                            Voir les demandes
                            <i class="bi bi-arrow-right"></i>
                        </a>
                    </div>
                </div>

                <!-- Card 2 -->
                <div class="stat-card success">
                    <div class="stat-header">
                        <div class="stat-icon">
                            <i class="bi bi-people"></i>
                        </div>
                        <div class="stat-trend up">
                            <i class="bi bi-arrow-up"></i>
                            +5%
                        </div>
                    </div>
                    <div class="stat-title">Utilisateurs actifs</div>
                    <div class="stat-value">1</div>
                    <div class="stat-footer">
                        <a href="<%= request.getContextPath() %>/admin/users" class="stat-link">
                            Gérer les utilisateurs
                            <i class="bi bi-arrow-right"></i>
                        </a>
                    </div>
                </div>

                <!-- Card 3 -->
                <div class="stat-card info">
                    <div class="stat-header">
                        <div class="stat-icon">
                            <i class="bi bi-building"></i>
                        </div>
                        <div class="stat-trend down">
                            <i class="bi bi-arrow-down"></i>
                            -2%
                        </div>
                    </div>
                    <div class="stat-title">Appartements disponibles</div>
                    <div class="stat-value">0</div>
                    <div class="stat-footer">
                        <a href="<%= request.getContextPath() %>/admin/apartments" class="stat-link">
                            Voir les appartements
                            <i class="bi bi-arrow-right"></i>
                        </a>
                    </div>
                </div>

                <!-- Card 4 -->
                <div class="stat-card warning">
                    <div class="stat-header">
                        <div class="stat-icon">
                            <i class="bi bi-currency-exchange"></i>
                        </div>
                        <div class="stat-trend up">
                            <i class="bi bi-arrow-up"></i>
                            +18%
                        </div>
                    </div>
                    <div class="stat-title">Paiements ce mois</div>
                    <div class="stat-value">0 <small style="font-size: 1rem; font-weight: 500;">MRU</small></div>
                    <div class="stat-footer">
                        <a href="<%= request.getContextPath() %>/admin/payments" class="stat-link">
                            Voir l'historique
                            <i class="bi bi-arrow-right"></i>
                        </a>
                    </div>
                </div>
            </div>

            <!-- Recent Activity Section with Pagination -->
            <div class="row mt-4">
                <div class="col-12">
                    <div class="card" style="background: var(--bg-secondary); border: 1px solid var(--border-color); border-radius: 1rem; overflow: hidden;">
                        <div class="card-header" style="background: var(--bg-secondary); border-bottom: 1px solid var(--border-color); padding: 1.5rem;">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h5 class="mb-1" style="font-weight: 700; color: var(--text-primary);">
                                        <i class="bi bi-clock-history me-2"></i>Demandes récentes
                                    </h5>
                                    <p class="mb-0" style="font-size: 0.875rem; color: var(--text-secondary);">
                                        Gérez les dernières demandes de location
                                    </p>
                                </div>
                                <div class="d-flex gap-2">
                                    <button class="btn btn-sm" style="background: var(--bg-primary); color: var(--text-primary); border: 1px solid var(--border-color); border-radius: 0.5rem; padding: 0.5rem 1rem;">
                                        <i class="bi bi-funnel me-1"></i>Filtrer
                                    </button>
                                    <button class="btn btn-sm" style="background: linear-gradient(135deg, var(--primary-color), var(--primary-dark)); color: white; border: none; border-radius: 0.5rem; padding: 0.5rem 1rem;">
                                        <i class="bi bi-plus-lg me-1"></i>Nouvelle demande
                                    </button>
                                </div>
                            </div>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0" style="border-collapse: separate; border-spacing: 0;">
                                    <thead style="background: var(--bg-primary); border-bottom: 2px solid var(--border-color);">
                                        <tr>
                                            <th style="padding: 1rem 1.5rem; font-weight: 600; font-size: 0.875rem; color: var(--text-secondary); text-transform: uppercase; letter-spacing: 0.05em;">
                                                <input type="checkbox" class="form-check-input" style="margin-top: 0;">
                                            </th>
                                            <th style="padding: 1rem 1.5rem; font-weight: 600; font-size: 0.875rem; color: var(--text-secondary); text-transform: uppercase; letter-spacing: 0.05em;">ID</th>
                                            <th style="padding: 1rem 1.5rem; font-weight: 600; font-size: 0.875rem; color: var(--text-secondary); text-transform: uppercase; letter-spacing: 0.05em;">Locataire</th>
                                            <th style="padding: 1rem 1.5rem; font-weight: 600; font-size: 0.875rem; color: var(--text-secondary); text-transform: uppercase; letter-spacing: 0.05em;">Appartement</th>
                                            <th style="padding: 1rem 1.5rem; font-weight: 600; font-size: 0.875rem; color: var(--text-secondary); text-transform: uppercase; letter-spacing: 0.05em;">Date</th>
                                            <th style="padding: 1rem 1.5rem; font-weight: 600; font-size: 0.875rem; color: var(--text-secondary); text-transform: uppercase; letter-spacing: 0.05em;">Montant</th>
                                            <th style="padding: 1rem 1.5rem; font-weight: 600; font-size: 0.875rem; color: var(--text-secondary); text-transform: uppercase; letter-spacing: 0.05em;">Statut</th>
                                            <th style="padding: 1rem 1.5rem; font-weight: 600; font-size: 0.875rem; color: var(--text-secondary); text-transform: uppercase; letter-spacing: 0.05em;">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr style="border-bottom: 1px solid var(--border-color); transition: background 0.2s ease;">
                                            <td style="padding: 1rem 1.5rem;">
                                                <input type="checkbox" class="form-check-input">
                                            </td>
                                            <td style="padding: 1rem 1.5rem; font-weight: 600; color: var(--text-primary);">#4501</td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div class="d-flex align-items-center gap-2">
                                                    <div style="width: 36px; height: 36px; border-radius: 50%; background: linear-gradient(135deg, #6366f1, #8b5cf6); display: flex; align-items: center; justify-content: center; color: white; font-weight: 600; font-size: 0.875rem;">
                                                        MA
                                                    </div>
                                                    <div>
                                                        <div style="font-weight: 600; color: var(--text-primary); font-size: 0.9375rem;">Mohamed Ahmed</div>
                                                        <div style="font-size: 0.75rem; color: var(--text-secondary);">ahmed@email.com</div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div style="font-weight: 500; color: var(--text-primary);">Appt 3 chambres</div>
                                                <div style="font-size: 0.75rem; color: var(--text-secondary);">Tevragh Zeina</div>
                                            </td>
                                            <td style="padding: 1rem 1.5rem; color: var(--text-secondary); font-size: 0.9375rem;">28 Jan 2026</td>
                                            <td style="padding: 1rem 1.5rem; font-weight: 600; color: var(--text-primary);">45,000 MRU</td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <span style="padding: 0.375rem 0.75rem; border-radius: 50px; font-size: 0.75rem; font-weight: 600; background: rgba(251, 191, 36, 0.1); color: #f59e0b;">
                                                    <i class="bi bi-clock me-1"></i>En attente
                                                </span>
                                            </td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div class="dropdown">
                                                    <button class="btn btn-sm" style="background: var(--bg-primary); border: 1px solid var(--border-color); border-radius: 0.5rem; padding: 0.375rem 0.75rem;" data-bs-toggle="dropdown">
                                                        <i class="bi bi-three-dots-vertical"></i>
                                                    </button>
                                                    <ul class="dropdown-menu dropdown-menu-end shadow">
                                                        <li><a class="dropdown-item" href="#"><i class="bi bi-eye me-2"></i>Voir</a></li>
                                                        <li><a class="dropdown-item" href="#"><i class="bi bi-check-circle me-2"></i>Approuver</a></li>
                                                        <li><a class="dropdown-item text-danger" href="#"><i class="bi bi-x-circle me-2"></i>Rejeter</a></li>
                                                    </ul>
                                                </div>
                                            </td>
                                        </tr>
                                        <tr style="border-bottom: 1px solid var(--border-color); transition: background 0.2s ease;">
                                            <td style="padding: 1rem 1.5rem;">
                                                <input type="checkbox" class="form-check-input">
                                            </td>
                                            <td style="padding: 1rem 1.5rem; font-weight: 600; color: var(--text-primary);">#4502</td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div class="d-flex align-items-center gap-2">
                                                    <div style="width: 36px; height: 36px; border-radius: 50%; background: linear-gradient(135deg, #10b981, #14b8a6); display: flex; align-items: center; justify-content: center; color: white; font-weight: 600; font-size: 0.875rem;">
                                                        FK
                                                    </div>
                                                    <div>
                                                        <div style="font-weight: 600; color: var(--text-primary); font-size: 0.9375rem;">Fatima Kane</div>
                                                        <div style="font-size: 0.75rem; color: var(--text-secondary);">fatima.k@email.com</div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div style="font-weight: 500; color: var(--text-primary);">Studio moderne</div>
                                                <div style="font-size: 0.75rem; color: var(--text-secondary);">Ksar</div>
                                            </td>
                                            <td style="padding: 1rem 1.5rem; color: var(--text-secondary); font-size: 0.9375rem;">27 Jan 2026</td>
                                            <td style="padding: 1rem 1.5rem; font-weight: 600; color: var(--text-primary);">25,000 MRU</td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <span style="padding: 0.375rem 0.75rem; border-radius: 50px; font-size: 0.75rem; font-weight: 600; background: rgba(16, 185, 129, 0.1); color: #10b981;">
                                                    <i class="bi bi-check-circle me-1"></i>Approuvée
                                                </span>
                                            </td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div class="dropdown">
                                                    <button class="btn btn-sm" style="background: var(--bg-primary); border: 1px solid var(--border-color); border-radius: 0.5rem; padding: 0.375rem 0.75rem;" data-bs-toggle="dropdown">
                                                        <i class="bi bi-three-dots-vertical"></i>
                                                    </button>
                                                    <ul class="dropdown-menu dropdown-menu-end shadow">
                                                        <li><a class="dropdown-item" href="#"><i class="bi bi-eye me-2"></i>Voir</a></li>
                                                        <li><a class="dropdown-item" href="#"><i class="bi bi-pencil me-2"></i>Modifier</a></li>
                                                        <li><a class="dropdown-item text-danger" href="#"><i class="bi bi-trash me-2"></i>Supprimer</a></li>
                                                    </ul>
                                                </div>
                                            </td>
                                        </tr>
                                        <tr style="border-bottom: 1px solid var(--border-color); transition: background 0.2s ease;">
                                            <td style="padding: 1rem 1.5rem;">
                                                <input type="checkbox" class="form-check-input">
                                            </td>
                                            <td style="padding: 1rem 1.5rem; font-weight: 600; color: var(--text-primary);">#4503</td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div class="d-flex align-items-center gap-2">
                                                    <div style="width: 36px; height: 36px; border-radius: 50%; background: linear-gradient(135deg, #3b82f6, #6366f1); display: flex; align-items: center; justify-content: center; color: white; font-weight: 600; font-size: 0.875rem;">
                                                        AS
                                                    </div>
                                                    <div>
                                                        <div style="font-weight: 600; color: var(--text-primary); font-size: 0.9375rem;">Aminata Sow</div>
                                                        <div style="font-size: 0.75rem; color: var(--text-secondary);">aminata@email.com</div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div style="font-weight: 500; color: var(--text-primary);">Appt 2 chambres</div>
                                                <div style="font-size: 0.75rem; color: var(--text-secondary);">Socogim</div>
                                            </td>
                                            <td style="padding: 1rem 1.5rem; color: var(--text-secondary); font-size: 0.9375rem;">26 Jan 2026</td>
                                            <td style="padding: 1rem 1.5rem; font-weight: 600; color: var(--text-primary);">35,000 MRU</td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <span style="padding: 0.375rem 0.75rem; border-radius: 50px; font-size: 0.75rem; font-weight: 600; background: rgba(239, 68, 68, 0.1); color: #ef4444;">
                                                    <i class="bi bi-x-circle me-1"></i>Rejetée
                                                </span>
                                            </td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div class="dropdown">
                                                    <button class="btn btn-sm" style="background: var(--bg-primary); border: 1px solid var(--border-color); border-radius: 0.5rem; padding: 0.375rem 0.75rem;" data-bs-toggle="dropdown">
                                                        <i class="bi bi-three-dots-vertical"></i>
                                                    </button>
                                                    <ul class="dropdown-menu dropdown-menu-end shadow">
                                                        <li><a class="dropdown-item" href="#"><i class="bi bi-eye me-2"></i>Voir</a></li>
                                                        <li><a class="dropdown-item" href="#"><i class="bi bi-arrow-clockwise me-2"></i>Réactiver</a></li>
                                                        <li><a class="dropdown-item text-danger" href="#"><i class="bi bi-trash me-2"></i>Supprimer</a></li>
                                                    </ul>
                                                </div>
                                            </td>
                                        </tr>
                                        <tr style="border-bottom: 1px solid var(--border-color); transition: background 0.2s ease;">
                                            <td style="padding: 1rem 1.5rem;">
                                                <input type="checkbox" class="form-check-input">
                                            </td>
                                            <td style="padding: 1rem 1.5rem; font-weight: 600; color: var(--text-primary);">#4504</td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div class="d-flex align-items-center gap-2">
                                                    <div style="width: 36px; height: 36px; border-radius: 50%; background: linear-gradient(135deg, #f59e0b, #f97316); display: flex; align-items: center; justify-content: center; color: white; font-weight: 600; font-size: 0.875rem;">
                                                        OB
                                                    </div>
                                                    <div>
                                                        <div style="font-weight: 600; color: var(--text-primary); font-size: 0.9375rem;">Ousmane Ba</div>
                                                        <div style="font-size: 0.75rem; color: var(--text-secondary);">ousmane.ba@email.com</div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div style="font-weight: 500; color: var(--text-primary);">Villa 4 chambres</div>
                                                <div style="font-size: 0.75rem; color: var(--text-secondary);">Matar</div>
                                            </td>
                                            <td style="padding: 1rem 1.5rem; color: var(--text-secondary); font-size: 0.9375rem;">25 Jan 2026</td>
                                            <td style="padding: 1rem 1.5rem; font-weight: 600; color: var(--text-primary);">80,000 MRU</td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <span style="padding: 0.375rem 0.75rem; border-radius: 50px; font-size: 0.75rem; font-weight: 600; background: rgba(251, 191, 36, 0.1); color: #f59e0b;">
                                                    <i class="bi bi-clock me-1"></i>En attente
                                                </span>
                                            </td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div class="dropdown">
                                                    <button class="btn btn-sm" style="background: var(--bg-primary); border: 1px solid var(--border-color); border-radius: 0.5rem; padding: 0.375rem 0.75rem;" data-bs-toggle="dropdown">
                                                        <i class="bi bi-three-dots-vertical"></i>
                                                    </button>
                                                    <ul class="dropdown-menu dropdown-menu-end shadow">
                                                        <li><a class="dropdown-item" href="#"><i class="bi bi-eye me-2"></i>Voir</a></li>
                                                        <li><a class="dropdown-item" href="#"><i class="bi bi-check-circle me-2"></i>Approuver</a></li>
                                                        <li><a class="dropdown-item text-danger" href="#"><i class="bi bi-x-circle me-2"></i>Rejeter</a></li>
                                                    </ul>
                                                </div>
                                            </td>
                                        </tr>
                                        <tr style="border-bottom: 1px solid var(--border-color); transition: background 0.2s ease;">
                                            <td style="padding: 1rem 1.5rem;">
                                                <input type="checkbox" class="form-check-input">
                                            </td>
                                            <td style="padding: 1rem 1.5rem; font-weight: 600; color: var(--text-primary);">#4505</td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div class="d-flex align-items-center gap-2">
                                                    <div style="width: 36px; height: 36px; border-radius: 50%; background: linear-gradient(135deg, #ec4899, #f43f5e); display: flex; align-items: center; justify-content: center; color: white; font-weight: 600; font-size: 0.875rem;">
                                                        MD
                                                    </div>
                                                    <div>
                                                        <div style="font-weight: 600; color: var(--text-primary); font-size: 0.9375rem;">Mariam Diallo</div>
                                                        <div style="font-size: 0.75rem; color: var(--text-secondary);">mariam.d@email.com</div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div style="font-weight: 500; color: var(--text-primary);">Appt 1 chambre</div>
                                                <div style="font-size: 0.75rem; color: var(--text-secondary);">Cinquième</div>
                                            </td>
                                            <td style="padding: 1rem 1.5rem; color: var(--text-secondary); font-size: 0.9375rem;">24 Jan 2026</td>
                                            <td style="padding: 1rem 1.5rem; font-weight: 600; color: var(--text-primary);">20,000 MRU</td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <span style="padding: 0.375rem 0.75rem; border-radius: 50px; font-size: 0.75rem; font-weight: 600; background: rgba(16, 185, 129, 0.1); color: #10b981;">
                                                    <i class="bi bi-check-circle me-1"></i>Approuvée
                                                </span>
                                            </td>
                                            <td style="padding: 1rem 1.5rem;">
                                                <div class="dropdown">
                                                    <button class="btn btn-sm" style="background: var(--bg-primary); border: 1px solid var(--border-color); border-radius: 0.5rem; padding: 0.375rem 0.75rem;" data-bs-toggle="dropdown">
                                                        <i class="bi bi-three-dots-vertical"></i>
                                                    </button>
                                                    <ul class="dropdown-menu dropdown-menu-end shadow">
                                                        <li><a class="dropdown-item" href="#"><i class="bi bi-eye me-2"></i>Voir</a></li>
                                                        <li><a class="dropdown-item" href="#"><i class="bi bi-pencil me-2"></i>Modifier</a></li>
                                                        <li><a class="dropdown-item text-danger" href="#"><i class="bi bi-trash me-2"></i>Supprimer</a></li>
                                                    </ul>
                                                </div>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                        
                        <!-- Pagination -->
                        <div class="card-footer" style="background: var(--bg-secondary); border-top: 1px solid var(--border-color); padding: 1.25rem 1.5rem;">
                            <div class="d-flex flex-column flex-md-row justify-content-between align-items-center gap-3">
                                <div style="color: var(--text-secondary); font-size: 0.875rem;">
                                    Affichage de <strong style="color: var(--text-primary);">1</strong> à <strong style="color: var(--text-primary);">5</strong> sur <strong style="color: var(--text-primary);">47</strong> demandes
                                </div>
                                
                                <nav aria-label="Pagination">
                                    <ul class="pagination mb-0" style="gap: 0.25rem;">
                                        <li class="page-item disabled">
                                            <a class="page-link" href="#" style="border: 1px solid var(--border-color); background: var(--bg-secondary); color: var(--text-secondary); border-radius: 0.5rem; padding: 0.5rem 0.75rem; margin: 0;">
                                                <i class="bi bi-chevron-left"></i>
                                            </a>
                                        </li>
                                        <li class="page-item active">
                                            <a class="page-link" href="#" style="border: none; background: linear-gradient(135deg, var(--primary-color), var(--primary-dark)); color: white; border-radius: 0.5rem; padding: 0.5rem 0.875rem; margin: 0 0.25rem; font-weight: 600;">1</a>
                                        </li>
                                        <li class="page-item">
                                            <a class="page-link" href="#" style="border: 1px solid var(--border-color); background: var(--bg-secondary); color: var(--text-primary); border-radius: 0.5rem; padding: 0.5rem 0.875rem; margin: 0 0.25rem; font-weight: 500;">2</a>
                                        </li>
                                        <li class="page-item">
                                            <a class="page-link" href="#" style="border: 1px solid var(--border-color); background: var(--bg-secondary); color: var(--text-primary); border-radius: 0.5rem; padding: 0.5rem 0.875rem; margin: 0 0.25rem; font-weight: 500;">3</a>
                                        </li>
                                        <li class="page-item">
                                            <a class="page-link" href="#" style="border: 1px solid var(--border-color); background: var(--bg-secondary); color: var(--text-primary); border-radius: 0.5rem; padding: 0.5rem 0.875rem; margin: 0 0.25rem; font-weight: 500;">4</a>
                                        </li>
                                        <li class="page-item">
                                            <a class="page-link" href="#" style="border: 1px solid var(--border-color); background: var(--bg-secondary); color: var(--text-primary); border-radius: 0.5rem; padding: 0.5rem 0.875rem; margin: 0 0.25rem; font-weight: 500;">5</a>
                                        </li>
                                        <li class="page-item disabled">
                                            <a class="page-link" href="#" style="border: 1px solid var(--border-color); background: var(--bg-secondary); color: var(--text-secondary); border-radius: 0.5rem; padding: 0.5rem 0.75rem; margin: 0 0.25rem;">...</a>
                                        </li>
                                        <li class="page-item">
                                            <a class="page-link" href="#" style="border: 1px solid var(--border-color); background: var(--bg-secondary); color: var(--text-primary); border-radius: 0.5rem; padding: 0.5rem 0.875rem; margin: 0 0.25rem; font-weight: 500;">10</a>
                                        </li>
                                        <li class="page-item">
                                            <a class="page-link" href="#" style="border: 1px solid var(--border-color); background: var(--bg-secondary); color: var(--text-primary); border-radius: 0.5rem; padding: 0.5rem 0.75rem; margin: 0;">
                                                <i class="bi bi-chevron-right"></i>
                                            </a>
                                        </li>
                                    </ul>
                                </nav>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>

    <script>
        // Theme Toggle
        const themeToggle = document.getElementById('themeToggle');
        const html = document.documentElement;
        const savedTheme = localStorage.getItem('theme') || 'light';

        html.setAttribute('data-bs-theme', savedTheme);
        updateThemeIcon(savedTheme);

        themeToggle.addEventListener('click', () => {
            const currentTheme = html.getAttribute('data-bs-theme');
            const newTheme = currentTheme === 'dark' ? 'light' : 'dark';
            html.setAttribute('data-bs-theme', newTheme);
            localStorage.setItem('theme', newTheme);
            updateThemeIcon(newTheme);
        });

        function updateThemeIcon(theme) {
            themeToggle.innerHTML = theme === 'dark' 
                ? '<i class="bi bi-sun-fill"></i>' 
                : '<i class="bi bi-moon-stars-fill"></i>';
        }

        // Mobile Menu Toggle
        const menuToggle = document.getElementById('menuToggle');
        const sidebar = document.getElementById('sidebar');
        const sidebarOverlay = document.getElementById('sidebarOverlay');

        menuToggle?.addEventListener('click', () => {
            sidebar.classList.toggle('show');
            sidebarOverlay.classList.toggle('show');
        });

        sidebarOverlay.addEventListener('click', () => {
            sidebar.classList.remove('show');
            sidebarOverlay.classList.remove('show');
        });
    </script>
</body>
</html>
