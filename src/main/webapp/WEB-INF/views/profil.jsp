<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="ma.ensa.model.Utilisateur" %>

<% Utilisateur utilisateur = (Utilisateur) session.getAttribute("utilisateur");
    if (utilisateur == null) { response.sendRedirect(request.getContextPath() + "/connexion");
        return;}
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mon profil - Don de sang</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/theme.css">
</head>
<body>
<div class="container">
    <header class="page-header">
        <h1>Bienvenue <%= utilisateur.getPrenom() %> !</h1>
        <p>Heureux de vous retrouver dans votre espace personnel.</p>
    </header>


    <div class="card profile-card">
        <div class="profile-header">
            <div class="profile-avatar">
                <%= utilisateur.getPrenom().substring(0, 1).toUpperCase() %>
            </div>
            <div>
                <h2><%= utilisateur.getPrenom() %> <%= utilisateur.getNom() %></h2>
                <span class="badge badge-donneur"><%= utilisateur.getRole() %></span>
            </div>
        </div>

        <div class="profile-details">
            <div class="profile-info">
                <span class="profile-label">Nom complet</span>
                <strong><%= utilisateur.getPrenom() %> <%= utilisateur.getNom() %></strong>
            </div>
            <div class="profile-info">
                <span class="profile-label">Adresse e-mail</span>
                <strong><%= utilisateur.getEmail() %></strong>
            </div>
            <div class="profile-info">
                <span class="profile-label">Rôle du compte</span>
                <strong><%= utilisateur.getRole() %></strong>
            </div>
        </div>
    </div>


    <div class="card">
        <h2 class="card-title">Mon espace donneur</h2>
        <p>Accédez aux services disponibles pour vous.</p>
        <div class="stack">
            <a class="btn btn-primary" href="<%= request.getContextPath() %>/collectes">Voir les collectes</a>
            <a class="btn btn-secondary" href="<%= request.getContextPath() %>/rendezvous?action=ajouter">
                Demander un rendez-vous</a>
            <a class="btn btn-secondary" href="<%= request.getContextPath() %>/rendezvous?action=mesRendezVous">
                Mes rendez-vous </a>
        </div>
    </div>

    <div class="form-actions">
        <a class="btn btn-danger" href="<%= request.getContextPath() %>/deconnexion">Se déconnecter</a>
    </div>

</div>
</body>
</html>