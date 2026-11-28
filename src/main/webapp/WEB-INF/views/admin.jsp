<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="ma.ensa.model.Utilisateur" %>
<%  Utilisateur utilisateur = (Utilisateur) session.getAttribute("utilisateur");
    if (utilisateur == null || !utilisateur.getRole().name().equals("ADMIN")) {
        response.sendRedirect(request.getContextPath() + "/connexion");
        return;}
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de bord | Gestion des dons de sang</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/theme.css">
</head>
<body class="admin-page">

<aside class="admin-sidebar">
    <div class="admin-logo">♥ Don<span>Action</span></div>

    <p class="admin-nav-title">Navigation</p>

    <nav class="admin-nav">
        <a class="active" href="<%= request.getContextPath() %>/admin">
            <span>⌂</span> Tableau de bord
        </a>
        <a href="<%= request.getContextPath() %>/donneurs">
            <span>♙</span> Gestion des donneurs
        </a>
        <a href="<%= request.getContextPath() %>/collectes">
            <span>♥</span> Gestion des collectes
        </a>
        <a href="<%= request.getContextPath() %>/rendezvous">
            <span>▦</span> Gestion des rendez-vous
        </a>
    </nav>

    <a class="admin-logout" href="<%= request.getContextPath() %>/deconnexion">
        ↪ Se déconnecter
    </a>
</aside>

<main class="admin-main">
    <header class="admin-header">
        <div>
            <h1>Tableau de bord</h1>
            <p>Vue générale de la gestion des dons de sang</p>
        </div>
        <span class="badge badge-admin">Administrateur</span>
    </header>

    <section class="admin-welcome">
        <div>
            <p class="admin-welcome-label">ESPACE ADMINISTRATION</p>
            <h2>Bienvenue, <%= utilisateur.getPrenom() %> !</h2>
            <p>
                Ensemble, chaque don compte.
                Gérez les donneurs, les collectes et les rendez-vous
                depuis votre espace d'administration.
            </p>
        </div>
        <div class="admin-welcome-icon">♥</div>
    </section>

    <section class="admin-section">
        <div class="admin-section-header">
            <div>
                <h2>Statistiques générales</h2>
                <p>Un aperçu de votre plateforme</p>
            </div>
        </div>

        <div class="admin-stats">
            <div class="admin-stat-card">
                <div class="admin-stat-icon">♙</div>
                <p>Utilisateurs</p>
                <strong><%= request.getAttribute("nombreUtilisateurs") %></strong>
            </div>

            <div class="admin-stat-card">
                <div class="admin-stat-icon">♥</div>
                <p>Donneurs</p>
                <strong><%= request.getAttribute("nombreDonneurs") %></strong>
            </div>

            <div class="admin-stat-card">
                <div class="admin-stat-icon">🩸</div>
                <p>Collectes</p>
                <strong><%= request.getAttribute("nombreCollectes") %></strong>
            </div>

            <div class="admin-stat-card">
                <div class="admin-stat-icon">▦</div>
                <p>Rendez-vous</p>
                <strong><%= request.getAttribute("nombreRendezVous") %></strong>
            </div>
        </div>
    </section>

    <section class="admin-section">
        <div class="admin-section-header">
            <div>
                <h2>État des activités</h2>
                <p>Suivi des opérations en cours</p>
            </div>
        </div>

        <div class="admin-activity">
            <div class="admin-activity-item">
                <span class="admin-activity-icon">🩸</span>
                <span>Collectes planifiées</span>
                <strong><%= request.getAttribute("collectesPlanifiees") %></strong>
            </div>

            <div class="admin-activity-item">
                <span class="admin-activity-icon">⏳</span>
                <span>Rendez-vous en attente</span>
                <strong><%= request.getAttribute("rendezVousEnAttente") %></strong>
            </div>

            <div class="admin-activity-item">
                <span class="admin-activity-icon">✓</span>
                <span>Rendez-vous confirmés</span>
                <strong><%= request.getAttribute("rendezVousConfirmes") %></strong>
            </div>
        </div>
    </section>

    <section class="admin-section">
        <div class="admin-section-header">
            <div>
                <h2>Accès rapide</h2>
                <p>Accédez directement aux différentes fonctionnalités</p>
            </div>
        </div>

        <div class="admin-management">
            <div class="admin-management-card">
                <div class="admin-management-icon">♙</div>
                <h3>Donneurs</h3>
                <p>Consulter et gérer les informations des donneurs inscrits.</p>
                <a href="<%= request.getContextPath() %>/donneurs">
                    Gérer les donneurs →
                </a>
            </div>

            <div class="admin-management-card">
                <div class="admin-management-icon">🩸</div>
                <h3>Collectes</h3>
                <p>Accéder aux campagnes et aux opérations de collecte de sang.</p>
                <a href="<%= request.getContextPath() %>/collectes">
                    Gérer les collectes →
                </a>
            </div>

            <div class="admin-management-card">
                <div class="admin-management-icon">▦</div>
                <h3>Rendez-vous</h3>
                <p>Consulter et suivre les rendez-vous des donneurs.</p>
                <a href="<%= request.getContextPath() %>/rendezvous">
                    Gérer les rendez-vous →
                </a>
            </div>
        </div>
    </section>

    <footer class="admin-footer">
        Gestion des dons de sang — Plateforme de solidarité ♥
    </footer>
</main>
</body>
</html>