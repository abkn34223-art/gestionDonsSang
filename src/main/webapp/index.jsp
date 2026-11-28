<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil - Gestion des dons de sang</title>

    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/theme.css">
</head>
<body class="home-page">
<header class="home-header">
    <div class="home-logo">GESTION DES DONS DE SANG</div>
    <nav class="home-nav">
        <a href="<%= request.getContextPath() %>/connexion">Connexion</a>
        <a href="<%= request.getContextPath() %>/inscription" class="nav-register">
            Devenir donneur
        </a>
    </nav>
</header>

<main class="home-hero">
    <div class="home-content">
        <span class="home-label">ENSEMBLE POUR LA VIE</span>

        <h1>Un don de sang peut sauver <span>trois vies.</span></h1>

        <p>
            Chaque don compte. Rejoignez notre plateforme pour participer
            aux collectes de sang et contribuer à sauver des vies.
        </p>

        <div class="home-actions">
            <a href="<%= request.getContextPath() %>/inscription"
               class="btn-home btn-primary">
                Devenir donneur
            </a>

            <a href="<%= request.getContextPath() %>/connexion"
               class="btn-home btn-secondary">
                Se connecter
            </a>
        </div>
    </div>

    <div class="home-visual">
        <div class="blood-circle">
            <span>♥</span>
        </div>
        <div class="home-quote">
            <strong>Un geste simple.</strong>
            <span>Un impact immense.</span>
        </div>
    </div>
</main>
<footer class="home-footer"><p>Chaque goutte compte. Chaque vie compte.</p></footer>
</body>
</html>