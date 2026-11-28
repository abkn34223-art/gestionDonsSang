<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription - DonAction</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/theme.css">
</head>
<body>
<div class="container auth-page">
    <div class="auth-box signup-box">
        <div class="signup-heading">
            <div class="signup-icon">♥</div>
            <h1>Rejoignez DonAction</h1>
            <p>Créez votre compte donneur et participez à sauver des vies.</p>
        </div>

        <% if (request.getAttribute("erreur") != null) { %>
        <div class="alert alert-danger">
            <%= request.getAttribute("erreur") %>
        </div>
        <% } %>

        <form action="<%= request.getContextPath() %>/inscription" method="post">
            <div class="grid-2">
                <div class="form-group">
                    <label for="nom">Nom</label>
                    <input class="form-control" type="text" id="nom"
                           name="nom" placeholder="Votre nom" required>
                </div>

                <div class="form-group">
                    <label for="prenom">Prénom</label>
                    <input class="form-control" type="text" id="prenom"
                           name="prenom" placeholder="Votre prénom" required>
                </div>

                <div class="form-group">
                    <label for="email">Adresse e-mail</label>
                    <input class="form-control" type="email" id="email"
                           name="email" placeholder="exemple@email.com" required>
                </div>

                <div class="form-group">
                    <label for="motDePasse">Mot de passe</label>
                    <input class="form-control" type="password" id="motDePasse"
                           name="motDePasse" placeholder="Votre mot de passe" required>
                </div>

                <div class="form-group">
                    <label for="dateNaissance">Date de naissance</label>
                    <input class="form-control" type="date" id="dateNaissance"
                           name="dateNaissance" required>
                </div>

                <div class="form-group">
                    <label for="telephone">Téléphone</label>
                    <input class="form-control" type="tel" id="telephone"
                           name="telephone" placeholder="Votre téléphone" required>
                </div>

                <div class="form-group">
                    <label for="groupeSanguin">Groupe sanguin</label>
                    <select class="form-control" id="groupeSanguin"
                            name="groupeSanguin" required>
                        <option value="">Choisir un groupe</option>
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
                    <input class="form-control" type="text" id="adresse"
                           name="adresse" placeholder="Votre adresse">
                </div>
            </div>

            <div class="form-actions signup-actions">
                <button type="submit" class="btn btn-primary">
                    Créer mon compte ♥
                </button>
            </div>
        </form>

        <div class="signup-footer">
            <p>Vous avez déjà un compte ?
                <a href="<%= request.getContextPath() %>/connexion">Se connecter</a>
            </p>
        </div>
    </div>
</div>
</body>
</html>
