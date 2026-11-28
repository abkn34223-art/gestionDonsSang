<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.ensa.model.Donneur" %>
<%@ page import="ma.ensa.model.Utilisateur" %>
<%@ page import="ma.ensa.model.Role" %>
<%
    Utilisateur utilisateurConnecte = (Utilisateur) session.getAttribute("utilisateur");
%>

<%  List<Donneur> donneurs = (List<Donneur>) request.getAttribute("donneurs"); %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des donneurs</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/theme.css">
</head>
<body>
<div class="container">
    <header class="page-header">
        <h1>Gestion des donneurs</h1>
        <p>Consultez et gérez les informations des donneurs enregistrés.</p>
    </header>



    <%
        String suppression = request.getParameter("suppression");
        String modification = request.getParameter("modification");
        String erreur = request.getParameter("erreur");

        if ("success".equals(suppression)) {
    %>
    <div class="alert alert-success">Donneur supprimé avec succès !</div>
    <% } else if ("error".equals(suppression)) { %>
    <div class="alert alert-danger">Impossible de supprimer ce donneur. Il possède peut-être des rendez-vous.</div>
    <% }

        if ("success".equals(modification)) {
    %>
    <div class="alert alert-success">Donneur modifié avec succès !</div>
    <% } else if ("modification".equals(erreur)) { %>
    <div class="alert alert-danger">Erreur lors de la modification du donneur.</div>
    <% } %>

    <div class="card">
        <div class="row">
            <h2 class="card-title">Liste des donneurs</h2>
            <div class="form-actions">
                <% if (utilisateurConnecte != null && utilisateurConnecte.getRole() == Role.ADMIN) { %>
                <a href="<%= request.getContextPath() %>/donneurs?action=ajouter"
                   style="display: inline-block;
          background: #b91c1c;
          color: white;
          padding: 10px 18px;
          border-radius: 8px;
          text-decoration: none;
          font-weight: bold;
          transition: background 0.3s;">
                    + Ajouter un donneur
                </a>
                <% } %>
                <span class="badge badge-donneur">
            <%= donneurs != null ? donneurs.size() : 0 %> donneur(s)
        </span>
            </div>
        </div>

        <div class="table-wrap">
            <table class="table">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Nom</th>
                    <th>Prénom</th>
                    <th>Email</th>
                    <th>Téléphone</th>
                    <th>Groupe sanguin</th>
                    <th>Adresse</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <% if (donneurs != null && !donneurs.isEmpty()) {
                    for (Donneur donneur : donneurs) {
                        Utilisateur utilisateur = donneur.getUtilisateur();
                %>
                <tr>
                    <td><%= donneur.getId() %></td>
                    <td><%= utilisateur.getNom() %></td>
                    <td><%= utilisateur.getPrenom() %></td>
                    <td><%= utilisateur.getEmail() %></td>
                    <td><%= donneur.getTelephone() %></td>
                    <td><strong><%= donneur.getGroupeSanguin() %></strong></td>
                    <td><%= donneur.getAdresse() %></td>
                    <td>
                        <div class="table-actions">
                            <a class="btn btn-secondary btn-sm"
                               href="<%= request.getContextPath() %>/donneurs?action=modifier&id=<%= donneur.getId() %>">
                                Modifier
                            </a>
                            <a class="btn btn-danger btn-sm"
                               href="<%= request.getContextPath() %>/donneurs?action=supprimer&id=<%= donneur.getId() %>"
                               onclick="return confirm('Voulez-vous vraiment supprimer ce donneur ?');">
                                Supprimer
                            </a>
                        </div>
                    </td>
                </tr>
                <%  }
                } else { %>
                <tr>
                    <td colspan="8" class="text-muted">
                        Aucun donneur enregistré.
                    </td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <div class="form-actions">
        <a class="btn btn-secondary" href="<%= request.getContextPath() %>/admin">Retour au tableau de bord
        </a>
    </div>
</div>
</body>
</html>
