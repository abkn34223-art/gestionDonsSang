<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="ma.ensa.model.Utilisateur" %>
<%@ page import="ma.ensa.model.Role" %>

<%
    Utilisateur utilisateur = (Utilisateur) session.getAttribute("utilisateur");

    if (utilisateur == null || utilisateur.getRole() != Role.ADMIN) {
        response.sendRedirect(request.getContextPath() + "/connexion");
        return;
    }
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter un donneur</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/assets/css/theme.css">
</head>

<body>

<div class="container">

    <header class="page-header">
        <h1>🩸 Ajouter un donneur</h1>
        <p>Enregistrez un nouveau donneur dans la plateforme.</p>
    </header>

    <div class="card">

        <h2 class="card-title">Informations du donneur</h2>

        <p>Veuillez remplir les informations suivantes pour créer le compte.</p>

        <% if (request.getAttribute("erreur") != null) { %>
        <div class="alert alert-danger">
            <%= request.getAttribute("erreur") %>
        </div>
        <% } %>

        <form action="<%= request.getContextPath() %>/donneurs"
              method="post">

            <input type="hidden" name="action" value="ajouter">

            <div class="form-group">
                <label for="nom">Nom</label>
                <input type="text" id="nom" name="nom"
                       placeholder="Saisir le nom" required>
            </div>

            <div class="form-group">
                <label for="prenom">Prénom</label>
                <input type="text" id="prenom" name="prenom"
                       placeholder="Saisir le prénom" required>
            </div>

            <div class="form-group">
                <label for="email">Adresse e-mail</label>
                <input type="email" id="email" name="email"
                       placeholder="exemple@email.com" required>
            </div>

            <div class="form-group">
                <label for="motDePasse">Mot de passe initial</label>
                <input type="password" id="motDePasse" name="motDePasse"
                       placeholder="8 caractères minimum"
                       minlength="8" required>
            </div>

            <div class="form-group">
                <label for="dateNaissance">Date de naissance</label>
                <input type="date" id="dateNaissance"
                       name="dateNaissance" required>
            </div>

            <div class="form-group">
                <label for="telephone">Téléphone</label>
                <input type="tel" id="telephone" name="telephone"
                       placeholder="Saisir le numéro de téléphone" required>
            </div>

            <div class="form-group">
                <label for="groupeSanguin">Groupe sanguin</label>
                <select id="groupeSanguin" name="groupeSanguin" required>
                    <option value="">Choisir un groupe sanguin</option>
                    <option value="A+">A+</option>
                    <option value="A-">A-</option>
                    <option value="B+">B+</option>
                    <option value="B-">B-</option>
                    <option value="AB+">AB+</option>
                    <option value="AB-">AB-</option>
                    <option value="O+">O+</option>
                    <option value="O-">O-</option>
                </select>
            </div>

            <div class="form-group">
                <label for="adresse">Adresse</label>
                <input type="text" id="adresse" name="adresse"
                       placeholder="Adresse du donneur (facultatif)">
            </div>

            <div class="form-actions">
                < <button type="submit"
                          style="background-color: #b91c1c;
                   color: white;
                   padding: 12px 24px;
                   border: none;
                   border-radius: 8px;
                   font-size: 15px;
                   font-weight: bold;
                   cursor: pointer;">
                Enregistrer le donneur
            </button>
                <a href="<%= request.getContextPath() %>/donneurs"
                   style="display:inline-block; padding:10px 18px;
                          border:1px solid #ccc; border-radius:8px;
                          text-decoration:none; color:#444;">
                    Annuler
                </a>
            </div>

        </form>
    </div>

</div>

</body>
</html>