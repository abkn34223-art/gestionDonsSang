<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="ma.ensa.model.Donneur" %>
<%@ page import="ma.ensa.model.Utilisateur" %>

<%  Donneur donneur = (Donneur) request.getAttribute("donneur");
    if (donneur == null) {
        response.sendRedirect(request.getContextPath() + "/donneurs");
        return;
    }
    Utilisateur utilisateur = donneur.getUtilisateur();
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier un donneur</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/theme.css">
</head>
<body>
<div class="container">
    <header class="page-header">
        <h1>Modifier un donneur</h1>
        <p>Mettez à jour les informations personnelles du donneur.</p>
    </header>

    <div class="card">
        <form action="<%= request.getContextPath() %>/donneurs" method="post">
            <input type="hidden" name="id" value="<%= donneur.getId() %>">

            <div class="grid-2">
                <div class="form-group">
                    <label for="nom">Nom</label>
                    <input class="form-control" type="text" id="nom" name="nom"
                           value="<%= utilisateur.getNom() %>" required>
                </div>

                <div class="form-group">
                    <label for="prenom">Prénom</label>
                    <input class="form-control" type="text" id="prenom" name="prenom"
                           value="<%= utilisateur.getPrenom() %>" required>
                </div>

                <div class="form-group">
                    <label for="email">Adresse e-mail</label>
                    <input class="form-control" type="email" id="email" name="email"
                           value="<%= utilisateur.getEmail() %>" required>
                </div>

                <div class="form-group">
                    <label for="telephone">Téléphone</label>
                    <input class="form-control" type="tel" id="telephone" name="telephone"
                           value="<%= donneur.getTelephone() %>" required>
                </div>

                <div class="form-group">
                    <label for="groupeSanguin">Groupe sanguin</label>
                    <select class="form-control" id="groupeSanguin" name="groupeSanguin" required>
                        <option value="A+" <%= "A+".equals(donneur.getGroupeSanguin()) ? "selected" : "" %>>A+</option>
                        <option value="A-" <%= "A-".equals(donneur.getGroupeSanguin()) ? "selected" : "" %>>A-</option>
                        <option value="B+" <%= "B+".equals(donneur.getGroupeSanguin()) ? "selected" : "" %>>B+</option>
                        <option value="B-" <%= "B-".equals(donneur.getGroupeSanguin()) ? "selected" : "" %>>B-</option>
                        <option value="AB+" <%= "AB+".equals(donneur.getGroupeSanguin()) ? "selected" : "" %>>AB+</option>
                        <option value="AB-" <%= "AB-".equals(donneur.getGroupeSanguin()) ? "selected" : "" %>>AB-</option>
                        <option value="O+" <%= "O+".equals(donneur.getGroupeSanguin()) ? "selected" : "" %>>O+</option>
                        <option value="O-" <%= "O-".equals(donneur.getGroupeSanguin()) ? "selected" : "" %>>O-</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="adresse">Adresse</label>
                    <input class="form-control" type="text" id="adresse" name="adresse"
                           value="<%= donneur.getAdresse() == null ? "" : donneur.getAdresse() %>">
                </div>
            </div>

            <div class="form-actions">
                <button type="submit" style="background-color: #b91c1c;
                   color: white;
                   padding: 12px 24px;
                   border: none;
                   border-radius: 8px;
                   font-size: 15px;
                   font-weight: bold;
                   cursor: pointer;">
                    Enregistrer les modifications
                </button>

                <a class="btn btn-secondary" href="<%= request.getContextPath() %>/donneurs">Annuler</a>
            </div>

        </form>

    </div>

</div>
</body>
</body>
</html>
