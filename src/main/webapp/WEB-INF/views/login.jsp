<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - DonAction</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/theme.css">
</head>
<body>
<div class="container auth-page">
    <div class="auth-box login-box">
        <div class="login-heading">
            <div class="login-icon">♥</div>
            <h1>Bon retour !</h1>
            <p>Connectez-vous à votre espace DonAction.</p>
        </div>

        <% if ("success".equals(request.getParameter("inscription"))) { %>
        <div class="alert alert-success">
            Inscription réussie ! Vous pouvez maintenant vous connecter.
        </div>
        <% } %>

        <% if (request.getAttribute("erreur") != null) { %>
        <div class="alert alert-danger">
            <%= request.getAttribute("erreur") %>
        </div>
        <% } %>

        <form action="<%= request.getContextPath() %>/connexion" method="post">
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

            <div class="form-actions login-actions">
                <button type="submit" class="btn btn-primary">
                    Se connecter
                </button>
            </div>
        </form>

        <div class="login-footer">
            <p>Pas encore de compte ?
                <a href="<%= request.getContextPath() %>/inscription">Créer un compte</a>
            </p>
        </div>
    </div>
</div>
</body>
</html>