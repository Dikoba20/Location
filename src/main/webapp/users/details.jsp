<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>

<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String id = request.getParameter("id");

    // Données appartement (temporairement en dur)
    String titre = "";
    String description = "";
    String prix = "";
    String prixMontant = "";
    String chambres = "";
    String sallesBain = "";
    String invites = "";
    String superficie = "";
    String quartier = "";
    String[] images = new String[4];

    if ("1".equals(id)) {
        titre = "Appartement Moderne";
        description = "Découvrez ce magnifique appartement moderne et spacieux situé en plein cœur du centre-ville. Entièrement meublé avec goût, il offre tout le confort nécessaire pour un séjour agréable. Les grandes fenêtres apportent une luminosité naturelle exceptionnelle et offrent une vue imprenable sur la ville.";
        prix = "450,000 MRU";
        prixMontant = "450000";
        chambres = "2";
        sallesBain = "1";
        invites = "4";
        superficie = "85 m²";
        quartier = "Centre-ville";
        images[0] = "apt1_1.jpg";
        images[1] = "apt1_2.jpg";
        images[2] = "apt1_3.jpg";
        images[3] = "apt1_4.jpg";

    } else if ("2".equals(id)) {
        titre = "Studio Confort";
        description = "Studio cosy et élégant, parfaitement climatisé et idéal pour les couples ou les voyageurs d'affaires. Cet espace optimisé combine fonctionnalité et style, avec un aménagement intelligent qui maximise chaque mètre carré. La décoration moderne crée une atmosphère chaleureuse et accueillante.";
        prix = "300,000 MRU";
        prixMontant = "300000";
        chambres = "1";
        sallesBain = "1";
        invites = "2";
        superficie = "45 m²";
        quartier = "Ksar";
        images[0] = "apt2_1.jpg";
        images[1] = "apt2_2.jpg";
        images[2] = "apt2_3.jpg";
        images[3] = "apt2_4.jpg";

    } else if ("3".equals(id)) {
        titre = "Appartement Familial";
        description = "Appartement spacieux et sécurisé avec un grand balcon offrant une vue panoramique. Idéal pour les familles, il dispose de chambres confortables, d'espaces de vie généreux et d'équipements modernes. Le quartier calme et résidentiel garantit tranquillité et sérénité.";
        prix = "600,000 MRU";
        prixMontant = "600000";
        chambres = "3";
        sallesBain = "2";
        invites = "6";
        superficie = "120 m²";
        quartier = "Tevragh Zeina";
        images[0] = "apt3_1.jpg";
        images[1] = "apt3_2.jpg";
        images[2] = "apt3_3.jpg";
        images[3] = "apt3_4.jpg";
    }
%>

<!DOCTYPE html>
<html lang="fr" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= titre %> - Immobilier Pro</title>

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
            min-height: 100vh;
        }

        /* Top Bar */
        .top-bar {
            background: var(--bg-secondary);
            border-bottom: 1px solid var(--border-color);
            padding: 1rem 0;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: var(--shadow-sm);
        }

        .top-bar-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .back-btn {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.625rem 1.25rem;
            background: var(--bg-primary);
            color: var(--text-primary);
            text-decoration: none;
            border-radius: 0.75rem;
            font-weight: 600;
            font-size: 0.9375rem;
            border: 1px solid var(--border-color);
            transition: all 0.2s ease;
        }

        .back-btn:hover {
            background: var(--bg-secondary);
            border-color: var(--primary-color);
            transform: translateX(-4px);
        }

        .top-bar-actions {
            display: flex;
            gap: 1rem;
            align-items: center;
        }

        .theme-toggle-btn {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            border: 1px solid var(--border-color);
            background: var(--bg-primary);
            color: var(--text-secondary);
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .theme-toggle-btn:hover {
            background: var(--bg-secondary);
            color: var(--text-primary);
            border-color: var(--primary-color);
        }

        /* Container */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
        }

        /* Image Gallery */
        .image-gallery {
            display: grid;
            grid-template-columns: 2fr 1fr;
            grid-template-rows: repeat(2, 300px);
            gap: 1rem;
            border-radius: 1.25rem;
            overflow: hidden;
            margin-bottom: 2rem;
        }

        .gallery-main {
            grid-row: span 2;
            position: relative;
            overflow: hidden;
            cursor: pointer;
        }

        .gallery-main img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.3s ease;
        }

        .gallery-main:hover img {
            transform: scale(1.05);
        }

        .gallery-item {
            position: relative;
            overflow: hidden;
            cursor: pointer;
        }

        .gallery-item img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.3s ease;
        }

        .gallery-item:hover img {
            transform: scale(1.05);
        }

        .show-all-btn {
            position: absolute;
            bottom: 1rem;
            right: 1rem;
            padding: 0.625rem 1.25rem;
            background: var(--bg-secondary);
            color: var(--text-primary);
            border: 1px solid var(--border-color);
            border-radius: 0.75rem;
            font-weight: 600;
            font-size: 0.875rem;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.2s ease;
        }

        .show-all-btn:hover {
            background: var(--bg-primary);
        }

        /* Content Grid */
        .content-grid {
            display: grid;
            grid-template-columns: 1fr 400px;
            gap: 2rem;
            align-items: start;
        }

        /* Main Content */
        .main-content {
            display: flex;
            flex-direction: column;
            gap: 2rem;
        }

        /* Header Section */
        .header-section {
            background: var(--bg-secondary);
            border: 1px solid var(--border-color);
            border-radius: 1.25rem;
            padding: 2rem;
            box-shadow: var(--shadow-sm);
        }

        .property-title {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: var(--text-primary);
        }

        .property-meta {
            display: flex;
            gap: 2rem;
            flex-wrap: wrap;
            margin-bottom: 1.5rem;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            color: var(--text-secondary);
            font-size: 0.9375rem;
        }

        .meta-item i {
            color: var(--primary-color);
            font-size: 1.125rem;
        }

        .meta-value {
            font-weight: 600;
            color: var(--text-primary);
        }

        /* Description */
        .description-section {
            background: var(--bg-secondary);
            border: 1px solid var(--border-color);
            border-radius: 1.25rem;
            padding: 2rem;
            box-shadow: var(--shadow-sm);
        }

        .section-title {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: var(--text-primary);
        }

        .description-text {
            line-height: 1.7;
            color: var(--text-secondary);
            font-size: 1rem;
        }

        /* Amenities */
        .amenities-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 1rem;
            margin-top: 1.5rem;
        }

        .amenity-item {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            padding: 1rem;
            background: var(--bg-primary);
            border-radius: 0.75rem;
            transition: all 0.2s ease;
        }

        .amenity-item:hover {
            background: var(--bg-secondary);
            transform: translateX(4px);
        }

        .amenity-icon {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.125rem;
        }

        .amenity-name {
            font-weight: 500;
            color: var(--text-primary);
        }

        /* Booking Card */
        .booking-card {
            background: var(--bg-secondary);
            border: 1px solid var(--border-color);
            border-radius: 1.25rem;
            padding: 2rem;
            box-shadow: var(--shadow-lg);
            position: sticky;
            top: 100px;
        }

        .price-section {
            margin-bottom: 2rem;
            padding-bottom: 1.5rem;
            border-bottom: 1px solid var(--border-color);
        }

        .price {
            font-size: 2.25rem;
            font-weight: 700;
            color: var(--primary-color);
            display: flex;
            align-items: baseline;
            gap: 0.5rem;
        }

        .price-period {
            font-size: 1rem;
            font-weight: 500;
            color: var(--text-secondary);
        }

        .price-note {
            font-size: 0.875rem;
            color: var(--text-secondary);
            margin-top: 0.5rem;
        }

        /* Booking Details */
        .booking-details {
            display: flex;
            flex-direction: column;
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0.75rem 0;
        }

        .detail-label {
            color: var(--text-secondary);
            font-size: 0.9375rem;
        }

        .detail-value {
            font-weight: 600;
            color: var(--text-primary);
        }

        /* Buttons */
        .btn-primary {
            width: 100%;
            padding: 1rem;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-dark));
            color: white;
            border: none;
            border-radius: 0.75rem;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(99, 102, 241, 0.3);
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(99, 102, 241, 0.4);
        }

        .btn-secondary {
            width: 100%;
            padding: 1rem;
            background: var(--bg-primary);
            color: var(--text-primary);
            border: 1px solid var(--border-color);
            border-radius: 0.75rem;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.2s ease;
            margin-top: 0.75rem;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .btn-secondary:hover {
            background: var(--bg-secondary);
            border-color: var(--primary-color);
        }

        /* Rules Section */
        .rules-section {
            margin-top: 1.5rem;
            padding-top: 1.5rem;
            border-top: 1px solid var(--border-color);
        }

        .rule-item {
            display: flex;
            align-items: flex-start;
            gap: 0.75rem;
            padding: 0.75rem 0;
            color: var(--text-secondary);
            font-size: 0.875rem;
        }

        .rule-item i {
            color: var(--primary-color);
            margin-top: 0.125rem;
        }

        /* Responsive */
        @media (max-width: 992px) {
            .content-grid {
                grid-template-columns: 1fr;
            }

            .booking-card {
                position: static;
            }

            .image-gallery {
                grid-template-columns: 1fr;
                grid-template-rows: 300px repeat(3, 200px);
            }

            .gallery-main {
                grid-row: span 1;
            }
        }

        @media (max-width: 768px) {
            .container {
                padding: 1rem;
            }

            .property-title {
                font-size: 1.5rem;
            }

            .property-meta {
                gap: 1rem;
            }

            .amenities-grid {
                grid-template-columns: 1fr;
            }

            .top-bar-content {
                padding: 0 1rem;
            }
        }
    </style>
</head>

<body>
    <!-- Top Bar -->
    <div class="top-bar">
        <div class="top-bar-content">
            <a href="<%= request.getContextPath() %>/users/dashboard.jsp" class="back-btn">
                <i class="bi bi-arrow-left"></i>
                Retour
            </a>
            <div class="top-bar-actions">
                <button class="theme-toggle-btn" id="themeToggle">
                    <i class="bi bi-moon-stars-fill"></i>
                </button>
            </div>
        </div>
    </div>

    <!-- Main Container -->
    <div class="container">
        <!-- Image Gallery -->
        <div class="image-gallery">
            <div class="gallery-main">
                <img src="<%= request.getContextPath() %>/assets/images/appartements/<%= images[0] %>" alt="<%= titre %>">
            </div>
            <div class="gallery-item">
                <img src="<%= request.getContextPath() %>/assets/images/appartements/<%= images[1] %>" alt="<%= titre %>">
            </div>
            <div class="gallery-item">
                <img src="<%= request.getContextPath() %>/assets/images/appartements/<%= images[2] %>" alt="<%= titre %>">
                <button class="show-all-btn">
                    <i class="bi bi-grid-3x3-gap"></i>
                    Voir toutes les photos
                </button>
            </div>
        </div>

        <!-- Content Grid -->
        <div class="content-grid">
            <!-- Main Content -->
            <div class="main-content">
                <!-- Header Section -->
                <div class="header-section">
                    <h1 class="property-title"><%= titre %></h1>
                    
                    <div class="property-meta">
                        <div class="meta-item">
                            <i class="bi bi-door-closed-fill"></i>
                            <span><span class="meta-value"><%= chambres %></span> chambre(s)</span>
                        </div>
                        <div class="meta-item">
                            <i class="bi bi-droplet-fill"></i>
                            <span><span class="meta-value"><%= sallesBain %></span> salle(s) de bain</span>
                        </div>
                        <div class="meta-item">
                            <i class="bi bi-people-fill"></i>
                            <span><span class="meta-value"><%= invites %></span> invités</span>
                        </div>
                        <div class="meta-item">
                            <i class="bi bi-rulers"></i>
                            <span><span class="meta-value"><%= superficie %></span></span>
                        </div>
                        <div class="meta-item">
                            <i class="bi bi-geo-alt-fill"></i>
                            <span><span class="meta-value"><%= quartier %></span></span>
                        </div>
                    </div>
                </div>

                <!-- Description -->
                <div class="description-section">
                    <h2 class="section-title">À propos de cet appartement</h2>
                    <p class="description-text"><%= description %></p>
                </div>

                <!-- Amenities -->
                <div class="description-section">
                    <h2 class="section-title">Commodités incluses</h2>
                    <div class="amenities-grid">
                        <div class="amenity-item">
                            <div class="amenity-icon">
                                <i class="bi bi-droplet-half"></i>
                            </div>
                            <span class="amenity-name">Eau chaude</span>
                        </div>
                        <div class="amenity-item">
                            <div class="amenity-icon">
                                <i class="bi bi-snow"></i>
                            </div>
                            <span class="amenity-name">Climatisation</span>
                        </div>
                        <div class="amenity-item">
                            <div class="amenity-icon">
                                <i class="bi bi-wifi"></i>
                            </div>
                            <span class="amenity-name">Wi-Fi haut débit</span>
                        </div>
                        <div class="amenity-item">
                            <div class="amenity-icon">
                                <i class="bi bi-tv"></i>
                            </div>
                            <span class="amenity-name">Télévision</span>
                        </div>
                        <div class="amenity-item">
                            <div class="amenity-icon">
                                <i class="bi bi-basket"></i>
                            </div>
                            <span class="amenity-name">Draps & serviettes</span>
                        </div>
                        <div class="amenity-item">
                            <div class="amenity-icon">
                                <i class="bi bi-shield-check"></i>
                            </div>
                            <span class="amenity-name">Sécurité 24/7</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Booking Card -->
            <div class="booking-card">
                <div class="price-section">
                    <div class="price">
                        <%= prix %>
                        <span class="price-period">/ mois</span>
                    </div>
                    <p class="price-note">Prix tout compris (charges incluses)</p>
                </div>

                <div class="booking-details">
                    <div class="detail-row">
                        <span class="detail-label">Disponibilité</span>
                        <span class="detail-value" style="color: var(--success-color);">
                            <i class="bi bi-check-circle-fill"></i> Disponible
                        </span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Durée minimum</span>
                        <span class="detail-value">1 mois</span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Caution</span>
                        <span class="detail-value">1 mois de loyer</span>
                    </div>
                </div>

                <a href="<%= request.getContextPath() %>/users/louer.jsp?id=<%= id %>" class="btn-primary">
                    <i class="bi bi-calendar-check"></i>
                    Réserver maintenant
                </a>

                <button class="btn-secondary">
                    <i class="bi bi-heart"></i>
                    Ajouter aux favoris
                </button>

                <div class="rules-section">
                    <h3 style="font-size: 1rem; font-weight: 600; margin-bottom: 1rem; color: var(--text-primary);">
                        Règles importantes
                    </h3>
                    <div class="rule-item">
                        <i class="bi bi-check-circle-fill"></i>
                        <span>Respect du voisinage requis</span>
                    </div>
                    <div class="rule-item">
                        <i class="bi bi-clock-fill"></i>
                        <span>Heures calmes après 22h</span>
                    </div>
                    <div class="rule-item">
                        <i class="bi bi-x-circle-fill" style="color: var(--danger-color);"></i>
                        <span>Animaux non autorisés</span>
                    </div>
                </div>
            </div>
        </div>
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
    </script>
</body>
</html>
