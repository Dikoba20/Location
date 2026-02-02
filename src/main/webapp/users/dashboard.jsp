<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>

<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>

<!DOCTYPE html>
<html lang="fr" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - <%= username %></title>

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
        .notif-btn 
        {
           padding: 0.625rem 1.25rem;
           background: rgba(255, 255, 255, 0.15);
           color: white;
           text-decoration: none;
           border-radius: 0.75rem;
           font-weight: 600;
           font-size: 0.9375rem;
           transition: all 0.2s ease;
           backdrop-filter: blur(10px);
           border: 1px solid rgba(255, 255, 255, 0.2);
           display: flex;
           align-items: center;
           gap: 0.5rem;
       }

       .notif-btn:hover
       {
           background: rgba(255, 255, 255, 0.25);
           transform: translateY(-2px);
       }
        

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background: var(--bg-primary);
            color: var(--text-primary);
            min-height: 100vh;
        }

        /* Header */
        .header {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-dark));
            color: white;
            padding: 2rem 0;
            box-shadow: var(--shadow-lg);
            position: relative;
        }

        .header-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header-content h1 {
            font-size: 1.875rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .header-content p {
            font-size: 1rem;
            opacity: 0.9;
        }

        .header-actions {
            display: flex;
            gap: 1rem;
            align-items: center;
        }

        .theme-toggle-btn {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            background: rgba(255, 255, 255, 0.1);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
            backdrop-filter: blur(10px);
        }

        .theme-toggle-btn:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: scale(1.05);
        }

        .logout-btn {
            padding: 0.625rem 1.25rem;
            background: rgba(255, 255, 255, 0.15);
            color: white;
            text-decoration: none;
            border-radius: 0.75rem;
            font-weight: 600;
            font-size: 0.9375rem;
            transition: all 0.2s ease;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.25);
            transform: translateY(-2px);
        }

        /* Container */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2.5rem 2rem;
        }

        /* Filter Bar */
        .filter-bar {
            background: var(--bg-secondary);
            border: 1px solid var(--border-color);
            border-radius: 1rem;
            padding: 1.5rem;
            margin-bottom: 2rem;
            display: flex;
            gap: 1rem;
            flex-wrap: wrap;
            align-items: center;
            box-shadow: var(--shadow-sm);
        }

        .filter-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .filter-label {
            font-size: 0.875rem;
            font-weight: 600;
            color: var(--text-secondary);
        }

        .filter-select {
            padding: 0.5rem 1rem;
            border: 1px solid var(--border-color);
            border-radius: 0.5rem;
            background: var(--bg-primary);
            color: var(--text-primary);
            font-size: 0.875rem;
            cursor: pointer;
            outline: none;
            transition: all 0.2s ease;
        }

        .filter-select:focus {
            border-color: var(--primary-color);
        }

        /* Apartments Grid */
        .apartments-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(360px, 1fr));
            gap: 2rem;
        }

        /* Apartment Card */
        .apartment-card {
            background: var(--bg-secondary);
            border: 1px solid var(--border-color);
            border-radius: 1.25rem;
            overflow: hidden;
            transition: all 0.3s ease;
            box-shadow: var(--shadow-md);
        }

        .apartment-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-lg);
            border-color: var(--primary-color);
        }

        /* Carousel */
        .carousel-container {
            position: relative;
            height: 260px;
            overflow: hidden;
            background: var(--bg-primary);
        }

        .carousel-track {
            display: flex;
            transition: transform 0.5s cubic-bezier(0.4, 0, 0.2, 1);
            height: 100%;
        }

        .carousel-slide {
            min-width: 100%;
            height: 100%;
        }

        .carousel-slide img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        /* Carousel Controls */
        .carousel-btn {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            width: 40px;
            height: 40px;
            background: rgba(255, 255, 255, 0.95);
            border: none;
            border-radius: 50%;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text-primary);
            font-size: 1.25rem;
            transition: all 0.2s ease;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            z-index: 10;
            opacity: 1;
        }

        .carousel-btn:hover {
            background: white;
            transform: translateY(-50%) scale(1.15);
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.25);
        }

        .carousel-btn:active {
            transform: translateY(-50%) scale(1.05);
        }

        .carousel-btn.prev {
            left: 1rem;
        }

        .carousel-btn.next {
            right: 1rem;
        }

        /* Carousel Indicators */
        .carousel-indicators {
            position: absolute;
            bottom: 1rem;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 0.5rem;
            z-index: 10;
        }

        .indicator {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.5);
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .indicator.active {
            width: 24px;
            border-radius: 4px;
            background: white;
        }

        /* Card Badge */
        .card-badge {
            position: absolute;
            top: 1rem;
            right: 1rem;
            padding: 0.375rem 0.75rem;
            background: var(--success-color);
            color: white;
            font-size: 0.75rem;
            font-weight: 600;
            border-radius: 50px;
            z-index: 5;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
        }

        /* Card Body */
        .card-body {
            padding: 1.5rem;
        }

        .card-title {
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 0.75rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .card-features {
            display: flex;
            gap: 1rem;
            margin-bottom: 1rem;
            flex-wrap: wrap;
        }

        .feature {
            display: flex;
            align-items: center;
            gap: 0.375rem;
            font-size: 0.875rem;
            color: var(--text-secondary);
        }

        .feature i {
            color: var(--primary-color);
            font-size: 1rem;
        }

        .card-price {
            font-size: 1.75rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 1.25rem;
            display: flex;
            align-items: baseline;
            gap: 0.5rem;
        }

        .price-period {
            font-size: 0.875rem;
            font-weight: 500;
            color: var(--text-secondary);
        }

        /* Card Footer */
        .card-footer {
            padding: 1rem 1.5rem;
            border-top: 1px solid var(--border-color);
            display: flex;
            gap: 0.75rem;
        }

        .btn {
            flex: 1;
            padding: 0.75rem 1.25rem;
            border: none;
            border-radius: 0.75rem;
            font-weight: 600;
            font-size: 0.9375rem;
            cursor: pointer;
            transition: all 0.2s ease;
            text-decoration: none;
            text-align: center;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-dark));
            color: white;
            box-shadow: 0 4px 12px rgba(99, 102, 241, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(99, 102, 241, 0.4);
        }

        .btn-secondary {
            background: var(--bg-primary);
            color: var(--text-primary);
            border: 1px solid var(--border-color);
        }

        .btn-secondary:hover {
            background: var(--bg-secondary);
            border-color: var(--primary-color);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .header-container {
                flex-direction: column;
                gap: 1.5rem;
                text-align: center;
            }

            .apartments-grid {
                grid-template-columns: 1fr;
            }

            .filter-bar {
                flex-direction: column;
                align-items: stretch;
            }

            .filter-item {
                flex-direction: column;
                align-items: stretch;
            }

            .filter-select {
                width: 100%;
            }
        }

        @media (max-width: 576px) {
            .container {
                padding: 1.5rem 1rem;
            }

            .header-content h1 {
                font-size: 1.5rem;
            }

            .card-footer {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>
    <!-- Header -->
    <header class="header">
        <div class="header-container">
            <div class="header-content">
                <h1>
                    Bienvenue <%= username %> 
                    <span style="font-size: 1.5rem;">👋</span>
                </h1>
                <p>Découvrez nos appartements disponibles</p>
            </div>
            
              <a href="<%= request.getContextPath() %>/notifications" class="notif-btn">
                  <i class="bi bi-bell-fill"></i>
                         
                          Notifications
              </a>
            
              
            <div class="header-actions">
                <button class="theme-toggle-btn" id="themeToggle">
                    <i class="bi bi-moon-stars-fill"></i>
                </button>
                <a href="<%= request.getContextPath() %>/logout" class="logout-btn">
                    <i class="bi bi-box-arrow-right"></i>
                    Déconnexion
                </a>
            </div>
        </div>
    </header>

    <!-- Main Container -->
    <div class="container">
        <!-- Filter Bar -->
        <div class="filter-bar">
            <div class="filter-item">
                <span class="filter-label">
                    <i class="bi bi-funnel me-1"></i>
                    Filtrer par:
                </span>
            </div>
            <div class="filter-item">
                <select class="filter-select">
                    <option>Tous les prix</option>
                    <option>Moins de 300 000 MRU</option>
                    <option>300 000 - 500 000 MRU</option>
                    <option>Plus de 500 000 MRU</option>
                </select>
            </div>
            <div class="filter-item">
                <select class="filter-select">
                    <option>Toutes les chambres</option>
                    <option>Studio</option>
                    <option>1 chambre</option>
                    <option>2 chambres</option>
                    <option>3+ chambres</option>
                </select>
            </div>
            <div class="filter-item">
                <select class="filter-select">
                    <option>Tous les quartiers</option>
                    <option>Centre-ville</option>
                    <option>Tevragh Zeina</option>
                    <option>Ksar</option>
                </select>
            </div>
        </div>

        <!-- Apartments Grid -->
        <div class="apartments-grid">
            <!-- Apartment 1 -->
            <div class="apartment-card">
                <div class="carousel-container">
                    <span class="card-badge">Disponible</span>
                    <div class="carousel-track" data-carousel="1">
                        <div class="carousel-slide">
                            <img src="<%= request.getContextPath() %>/assets/images/appartements/apt1_1.jpg" alt="Appartement 1 - Image 1">
                        </div>
                        <div class="carousel-slide">
                            <img src="<%= request.getContextPath() %>/assets/images/appartements/apt1_2.jpg" alt="Appartement 1 - Image 2">
                        </div>
                        <div class="carousel-slide">
                            <img src="<%= request.getContextPath() %>/assets/images/appartements/apt1_3.jpg" alt="Appartement 1 - Image 3">
                        </div>
                        <div class="carousel-slide">
                            <img src="<%= request.getContextPath() %>/assets/images/appartements/apt1_4.jpg" alt="Appartement 1 - Image 4">
                        </div>
                    </div>
                    <button class="carousel-btn prev" onclick="moveCarousel(1, -1)">
                        <i class="bi bi-chevron-left"></i>
                    </button>
                    <button class="carousel-btn next" onclick="moveCarousel(1, 1)">
                        <i class="bi bi-chevron-right"></i>
                    </button>
                    <div class="carousel-indicators">
                        <span class="indicator active" onclick="goToSlide(1, 0)"></span>
                        <span class="indicator" onclick="goToSlide(1, 1)"></span>
                        <span class="indicator" onclick="goToSlide(1, 2)"></span>
                        <span class="indicator" onclick="goToSlide(1, 3)"></span>
                    </div>
                </div>
                <div class="card-body">
                    <h3 class="card-title">
                        <i class="bi bi-building" style="color: var(--primary-color);"></i>
                        Appartement Moderne
                    </h3>
                    <div class="card-features">
                        <div class="feature">
                            <i class="bi bi-door-closed-fill"></i>
                            <span>2 chambres</span>
                        </div>
                        <div class="feature">
                            <i class="bi bi-geo-alt-fill"></i>
                            <span>Centre-ville</span>
                        </div>
                        <div class="feature">
                            <i class="bi bi-check-circle-fill"></i>
                            <span>Meublé</span>
                        </div>
                    </div>
                    <div class="card-price">
                        450,000 <span class="price-period">MRU/mois</span>
                    </div>
                </div>
                <div class="card-footer">
                    <a href="<%= request.getContextPath() %>/users/details.jsp?id=1" class="btn btn-primary">
                        <i class="bi bi-eye"></i>
                        Voir détails
                    </a>
                    <button class="btn btn-secondary">
                        <i class="bi bi-heart"></i>
                    </button>
                </div>
            </div>

            <!-- Apartment 2 -->
            <div class="apartment-card">
                <div class="carousel-container">
                    <span class="card-badge">Disponible</span>
                    <div class="carousel-track" data-carousel="2">
                        <div class="carousel-slide">
                            <img src="<%= request.getContextPath() %>/assets/images/appartements/apt2_1.jpg" alt="Appartement 2 - Image 1">
                        </div>
                        <div class="carousel-slide">
                            <img src="<%= request.getContextPath() %>/assets/images/appartements/apt2_2.jpg" alt="Appartement 2 - Image 2">
                        </div>
                        <div class="carousel-slide">
                            <img src="<%= request.getContextPath() %>/assets/images/appartements/apt2_3.jpg" alt="Appartement 2 - Image 3">
                        </div>
                        <div class="carousel-slide">
                            <img src="<%= request.getContextPath() %>/assets/images/appartements/apt2_4.jpg" alt="Appartement 2 - Image 4">
                        </div>
                    </div>
                    <button class="carousel-btn prev" onclick="moveCarousel(2, -1)">
                        <i class="bi bi-chevron-left"></i>
                    </button>
                    <button class="carousel-btn next" onclick="moveCarousel(2, 1)">
                        <i class="bi bi-chevron-right"></i>
                    </button>
                    <div class="carousel-indicators">
                        <span class="indicator active" onclick="goToSlide(2, 0)"></span>
                        <span class="indicator" onclick="goToSlide(2, 1)"></span>
                        <span class="indicator" onclick="goToSlide(2, 2)"></span>
                        <span class="indicator" onclick="goToSlide(2, 3)"></span>
                    </div>
                </div>
                <div class="card-body">
                    <h3 class="card-title">
                        <i class="bi bi-building" style="color: var(--primary-color);"></i>
                        Studio Confort
                    </h3>
                    <div class="card-features">
                        <div class="feature">
                            <i class="bi bi-door-closed-fill"></i>
                            <span>1 chambre</span>
                        </div>
                        <div class="feature">
                            <i class="bi bi-snow"></i>
                            <span>Climatisé</span>
                        </div>
                        <div class="feature">
                            <i class="bi bi-p-square-fill"></i>
                            <span>Parking</span>
                        </div>
                    </div>
                    <div class="card-price">
                        300,000 <span class="price-period">MRU/mois</span>
                    </div>
                </div>
                <div class="card-footer">
                    <a href="<%= request.getContextPath() %>/users/details.jsp?id=2" class="btn btn-primary">
                        <i class="bi bi-eye"></i>
                        Voir détails
                    </a>
                    <button class="btn btn-secondary">
                        <i class="bi bi-heart"></i>
                    </button>
                </div>
            </div>

            <!-- Apartment 3 -->
            <div class="apartment-card">
                <div class="carousel-container">
                    <span class="card-badge">Disponible</span>
                    <div class="carousel-track" data-carousel="3">
                        <div class="carousel-slide">
                            <img src="<%= request.getContextPath() %>/assets/images/appartements/apt3_1.jpg" alt="Appartement 3 - Image 1">
                        </div>
                        <div class="carousel-slide">
                            <img src="<%= request.getContextPath() %>/assets/images/appartements/apt3_2.jpg" alt="Appartement 3 - Image 2">
                        </div>
                        <div class="carousel-slide">
                            <img src="<%= request.getContextPath() %>/assets/images/appartements/apt3_3.jpg" alt="Appartement 3 - Image 3">
                        </div>
                        <div class="carousel-slide">
                            <img src="<%= request.getContextPath() %>/assets/images/appartements/apt3_4.jpg" alt="Appartement 3 - Image 4">
                        </div>
                    </div>
                    <button class="carousel-btn prev" onclick="moveCarousel(3, -1)">
                        <i class="bi bi-chevron-left"></i>
                    </button>
                    <button class="carousel-btn next" onclick="moveCarousel(3, 1)">
                        <i class="bi bi-chevron-right"></i>
                    </button>
                    <div class="carousel-indicators">
                        <span class="indicator active" onclick="goToSlide(3, 0)"></span>
                        <span class="indicator" onclick="goToSlide(3, 1)"></span>
                        <span class="indicator" onclick="goToSlide(3, 2)"></span>
                        <span class="indicator" onclick="goToSlide(3, 3)"></span>
                    </div>
                </div>
                <div class="card-body">
                    <h3 class="card-title">
                        <i class="bi bi-building" style="color: var(--primary-color);"></i>
                        Appartement Familial
                    </h3>
                    <div class="card-features">
                        <div class="feature">
                            <i class="bi bi-door-closed-fill"></i>
                            <span>3 chambres</span>
                        </div>
                        <div class="feature">
                            <i class="bi bi-balloon-fill"></i>
                            <span>Balcon</span>
                        </div>
                        <div class="feature">
                            <i class="bi bi-shield-check"></i>
                            <span>Sécurisé</span>
                        </div>
                    </div>
                    <div class="card-price">
                        600,000 <span class="price-period">MRU/mois</span>
                    </div>
                </div>
                <div class="card-footer">
                    <a href="<%= request.getContextPath() %>/users/details.jsp?id=3" class="btn btn-primary">
                        <i class="bi bi-eye"></i>
                        Voir détails
                    </a>
                    <button class="btn btn-secondary">
                        <i class="bi bi-heart"></i>
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script>
        // ==================== THEME TOGGLE ====================
        const themeToggle = document.getElementById('themeToggle');
        const html = document.documentElement;
        const savedTheme = localStorage.getItem('theme') || 'light';

        html.setAttribute('data-bs-theme', savedTheme);
        updateThemeIcon(savedTheme);

        themeToggle.addEventListener('click', function() {
            const currentTheme = html.getAttribute('data-bs-theme');
            const newTheme = currentTheme === 'dark' ? 'light' : 'dark';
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

        // ==================== CAROUSEL SYSTEM ====================
        function Carousel(carouselId) {
            var self = this;
            self.id = carouselId;
            self.currentIndex = 0;
            self.track = document.querySelector('[data-carousel="' + carouselId + '"]');
            self.slides = self.track ? self.track.querySelectorAll('.carousel-slide') : [];
            self.totalSlides = self.slides.length;
            self.container = self.track ? self.track.closest('.carousel-container') : null;
            self.indicators = self.container ? self.container.querySelectorAll('.indicator') : [];
            
            console.log('Carousel ' + carouselId + ': ' + self.totalSlides + ' slides found');

            self.next = function() {
                self.currentIndex = (self.currentIndex + 1) % self.totalSlides;
                self.update();
            };

            self.prev = function() {
                self.currentIndex = (self.currentIndex - 1 + self.totalSlides) % self.totalSlides;
                self.update();
            };

            self.goTo = function(index) {
                self.currentIndex = index;
                self.update();
            };

            self.update = function() {
                if (!self.track) return;
                
                var offset = -self.currentIndex * 100;
                self.track.style.transform = 'translateX(' + offset + '%)';
                
                // Update indicators
                for (var i = 0; i < self.indicators.length; i++) {
                    if (i === self.currentIndex) {
                        self.indicators[i].classList.add('active');
                    } else {
                        self.indicators[i].classList.remove('active');
                    }
                }
                
                console.log('Carousel ' + self.id + ' moved to slide ' + (self.currentIndex + 1) + '/' + self.totalSlides);
            };
        }

        // Global carousel instances
        var carousels = {};

        // Initialize carousels when DOM is ready
        window.addEventListener('DOMContentLoaded', function() {
            console.log('Initializing carousels...');
            
            // Find all carousels and create instances
            var tracks = document.querySelectorAll('[data-carousel]');
            for (var i = 0; i < tracks.length; i++) {
                var id = tracks[i].getAttribute('data-carousel');
                carousels[id] = new Carousel(id);
                console.log('Carousel ' + id + ' initialized successfully');
            }

            // Add event listeners to buttons
            var buttons = document.querySelectorAll('.carousel-btn');
            for (var i = 0; i < buttons.length; i++) {
                buttons[i].addEventListener('click', function(e) {
                    e.preventDefault();
                    e.stopPropagation();
                    
                    var container = this.closest('.carousel-container');
                    var track = container.querySelector('[data-carousel]');
                    var carouselId = track.getAttribute('data-carousel');
                    
                    if (this.classList.contains('prev')) {
                        console.log('Prev button clicked for carousel ' + carouselId);
                        if (carousels[carouselId]) {
                            carousels[carouselId].prev();
                        }
                    } else if (this.classList.contains('next')) {
                        console.log('Next button clicked for carousel ' + carouselId);
                        if (carousels[carouselId]) {
                            carousels[carouselId].next();
                        }
                    }
                });
            }

            // Add click handlers to indicators
            var allIndicators = document.querySelectorAll('.indicator');
            for (var i = 0; i < allIndicators.length; i++) {
                allIndicators[i].addEventListener('click', function(e) {
                    e.preventDefault();
                    e.stopPropagation();
                    
                    var container = this.closest('.carousel-container');
                    var track = container.querySelector('[data-carousel]');
                    var carouselId = track.getAttribute('data-carousel');
                    var indicators = container.querySelectorAll('.indicator');
                    var localIndex = Array.prototype.indexOf.call(indicators, this);
                    
                    console.log('Indicator clicked: carousel ' + carouselId + ', index ' + localIndex);
                    if (carousels[carouselId]) {
                        carousels[carouselId].goTo(localIndex);
                    }
                });
            }
        });

        // Global functions for button onclick handlers (backup)
        function moveCarousel(carouselId, direction) {
            console.log('moveCarousel called: ID=' + carouselId + ', direction=' + direction);
            
            if (!carousels[carouselId]) {
                console.error('Carousel ' + carouselId + ' not found!');
                return;
            }
            
            if (direction > 0) {
                carousels[carouselId].next();
            } else {
                carousels[carouselId].prev();
            }
        }

        function goToSlide(carouselId, index) {
            console.log('goToSlide called: ID=' + carouselId + ', index=' + index);
            
            if (!carousels[carouselId]) {
                console.error('Carousel ' + carouselId + ' not found!');
                return;
            }
            
            carousels[carouselId].goTo(index);
        }

        // Keyboard navigation (optional)
        document.addEventListener('keydown', function(e) {
            if (e.key === 'ArrowLeft') {
                for (var id in carousels) {
                    if (carousels.hasOwnProperty(id)) {
                        carousels[id].prev();
                    }
                }
            } else if (e.key === 'ArrowRight') {
                for (var id in carousels) {
                    if (carousels.hasOwnProperty(id)) {
                        carousels[id].next();
                    }
                }
            }
        });
    </script>
</body>
</html>
