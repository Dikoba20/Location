<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page session="true" %>

<%
    String role = (String) session.getAttribute("role");
    Integer ownerId = (Integer) session.getAttribute("userId");

    if (ownerId == null || !"OWNER".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // Récupération des messages
    String successMsg = (String) session.getAttribute("successMsg");
    String errorMsg = (String) session.getAttribute("errorMsg");

    // On supprime les messages pour qu'ils n'apparaissent qu'une seule fois
    session.removeAttribute("successMsg");
    session.removeAttribute("errorMsg");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter un appartement</title>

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
            max-width: 600px;
            margin: 50px auto;
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
        }

        .header {
            text-align: center;
            margin-bottom: 35px;
        }

        .header-icon {
            font-size: 3.5em;
            margin-bottom: 15px;
            display: block;
        }

        h2 {
            color: #333;
            font-size: 2em;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #666;
            font-size: 0.95em;
        }

        .form-group {
            margin-bottom: 25px;
        }

        label {
            display: block;
            color: #333;
            font-weight: 600;
            margin-bottom: 8px;
            font-size: 0.95em;
        }

        input[type="text"],
        input[type="number"],
        textarea {
            width: 100%;
            padding: 14px 18px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 1em;
            font-family: inherit;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
        }

        input[type="text"]:focus,
        input[type="number"]:focus,
        textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        textarea {
            resize: vertical;
            min-height: 120px;
        }

        .file-input-wrapper {
            position: relative;
            overflow: hidden;
            display: inline-block;
            width: 100%;
        }

        .file-input-label {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 14px 18px;
            background: #f8f9fa;
            border: 2px dashed #667eea;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s ease;
            color: #667eea;
            font-weight: 600;
        }

        .file-input-label:hover {
            background: #eef0ff;
            border-color: #764ba2;
        }

        .file-input-label.has-file {
            background: #e8f5e9;
            border-color: #4CAF50;
            color: #2e7d32;
        }

        input[type="file"] {
            position: absolute;
            left: -9999px;
        }

        .file-icon {
            margin-right: 10px;
            font-size: 1.3em;
        }

        .file-name {
            margin-top: 8px;
            font-size: 0.9em;
            color: #666;
            font-style: italic;
        }

        button[type="submit"] {
            width: 100%;
            padding: 16px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1.1em;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
            margin-top: 10px;
        }

        button[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
        }

        button[type="submit"]:active {
            transform: translateY(0);
        }

        .back-link {
            display: inline-block;
            margin-bottom: 20px;
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .back-link:hover {
            color: #764ba2;
        }

        .back-arrow {
            margin-right: 5px;
        }

        .required {
            color: #f5576c;
        }

        .input-icon {
            position: relative;
        }

        .currency-symbol {
            position: absolute;
            right: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #999;
            font-weight: 600;
            pointer-events: none;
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

        @media (max-width: 768px) {
            .container {
                margin: 20px auto;
                padding: 25px;
            }

            h2 {
                font-size: 1.6em;
            }

            .alert {
                font-size: 0.9em;
                padding: 15px 20px;
            }
        }
    </style>
</head>

<body>

<div class="container">
    <a href="<%= request.getContextPath() %>/owner/dashboard.jsp" class="back-link">
        <span class="back-arrow">←</span> Retour au dashboard
    </a>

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

    <div class="header">
        <span class="header-icon">🏢</span>
        <h2>Ajouter un appartement</h2>
        <p class="subtitle">Enregistrez un nouveau bien dans votre portefeuille</p>
    </div>

    <form action="<%= request.getContextPath() %>/addApartment"
          method="post"
          enctype="multipart/form-data">

        <div class="form-group">
            <label for="adresse">
                Adresse <span class="required">*</span>
            </label>
            <input type="text" 
                   id="adresse" 
                   name="adresse" 
                   placeholder="Ex: 123 Rue de la République, Nouakchott" 
                   required>
        </div>

        <div class="form-group">
            <label for="prix">
                Prix mensuel (MRU) <span class="required">*</span>
            </label>
            <div class="input-icon">
                <input type="number" 
                       id="prix" 
                       name="prix" 
                       placeholder="Ex: 50000" 
                       min="0"
                       step="1000"
                       required>
                <span class="currency-symbol">MRU</span>
            </div>
        </div>

        <div class="form-group">
            <label for="superficie">
                Superficie (m²) <span class="required">*</span>
            </label>
            <div class="input-icon">
                <input type="number" 
                       id="superficie" 
                       name="superficie" 
                       placeholder="Ex: 85" 
                       min="1"
                       step="1"
                       required>
                <span class="currency-symbol">m²</span>
            </div>
        </div>

        <div class="form-group">
            <label for="description">
                Description
            </label>
            <textarea id="description" 
                      name="description" 
                      placeholder="Décrivez votre appartement : nombre de chambres, équipements, proximités, etc." 
                      rows="5"></textarea>
        </div>

        <div class="form-group">
            <label>
                Photo de l'appartement <span class="required">*</span>
            </label>
            <div class="file-input-wrapper">
                <label for="photo" class="file-input-label" id="fileLabel">
                    <span class="file-icon">📷</span>
                    <span id="fileLabelText">Cliquez pour choisir une photo</span>
                </label>
                <input type="file" 
                       id="photo" 
                       name="photo" 
                       accept="image/*" 
                       required>
            </div>
            <div id="fileName" class="file-name"></div>
        </div>

        <button type="submit">
            ✓ Enregistrer l'appartement
        </button>
    </form>
</div>

<script>
    // File input handling
    const fileInput = document.getElementById('photo');
    const fileLabel = document.getElementById('fileLabel');
    const fileLabelText = document.getElementById('fileLabelText');
    const fileName = document.getElementById('fileName');

    fileInput.addEventListener('change', function(e) {
        if (e.target.files.length > 0) {
            const file = e.target.files[0];
            fileLabel.classList.add('has-file');
            fileLabelText.textContent = '✓ Photo sélectionnée';
            fileName.textContent = '📁 ' + file.name;
        } else {
            fileLabel.classList.remove('has-file');
            fileLabelText.textContent = 'Cliquez pour choisir une photo';
            fileName.textContent = '';
        }
    });

    // Form validation
    document.querySelector('form').addEventListener('submit', function(e) {
        const prix = document.getElementById('prix').value;
        const superficie = document.getElementById('superficie').value;

        if (prix <= 0) {
            alert('Le prix doit être supérieur à 0');
            e.preventDefault();
            return false;
        }

        if (superficie <= 0) {
            alert('La superficie doit être supérieure à 0');
            e.preventDefault();
            return false;
        }
    });
</script>

</body>
</html>
