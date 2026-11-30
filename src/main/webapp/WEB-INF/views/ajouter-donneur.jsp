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

    <style>
        body {background: #f7f8fc;}
        .container {
            max-width: 950px;
            margin: 45px auto;
            padding: 0 20px;
        }
        .page-header {text-align: center;margin-bottom: 30px;}
        .page-header h1 {color: #991b1b;font-size: 30px;margin-bottom: 10px;}
        .page-header p {color: #6b7280;font-size: 15px;}
        .card {
            background: white;padding: 35px;border-radius: 16px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.07);border: 1px solid #eeeeee;}
        .card-title {
            color: #991b1b;font-size: 22px;margin-bottom: 8px;}
        .card-description {
            color: #777;margin-bottom: 28px;font-size: 14px;}
        .section-title {
            grid-column: 1 / -1;color: #991b1b;font-size: 16px;
            font-weight: 700;padding-bottom: 10px;margin-top: 10px;border-bottom: 1px solid #f0dada;}
        .form-grid {
            display: grid;grid-template-columns: repeat(2, minmax(0, 1fr));gap: 22px 25px;}
        .form-group {
            display: flex;flex-direction: column;gap: 8px;}
        .form-group label {
            color: #374151;
            font-weight: 600;
            font-size: 14px;
        }
        .form-group input,
        .form-group select {
            width: 100%;
            box-sizing: border-box;
            padding: 12px 14px;border: 1px solid #d1d5db;border-radius: 9px;background: #fff;
            color: #333;font-size: 14px;outline: none;transition: 0.2s ease;
        }
        .form-group input:focus,
        .form-group select:focus {
            border-color: #b91c1c;box-shadow: 0 0 0 3px rgba(185, 28, 28, 0.10);
        }
        .form-group input::placeholder {color: #a1a1aa;}
        .form-actions {
            display: flex;
            justify-content: flex-end;align-items: center;gap: 12px;margin-top: 32px;
            padding-top: 22px;border-top: 1px solid #eee;}
        .btn-submit {
            background: #b91c1c;
            color: white;
            padding: 12px 24px;border: none;border-radius: 9px;font-size: 14px;font-weight: 700;
            cursor: pointer;transition: 0.2s ease;
        }
        .btn-submit:hover {
            background: #991b1b;transform: translateY(-1px);}
        .btn-cancel {
            display: inline-block;
            padding: 11px 22px;
            border: 1px solid #d1d5db;
            border-radius: 9px;text-decoration: none;color: #4b5563;font-size: 14px;
            font-weight: 600;transition: 0.2s ease;
        }
        .btn-cancel:hover {background: #f3f4f6;}
        .alert-danger {
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;padding: 13px 16px;border-radius: 9px;margin-bottom: 22px;
        }

        @media (max-width: 650px) {
            .container {margin: 25px auto;padding: 0 12px;}
            .card {padding: 22px 18px;}
            .form-grid {
                grid-template-columns: 1fr;gap: 18px;}
            .page-header h1 {font-size: 24px;}
            .form-actions {flex-direction: column;}
            .btn-submit,
            .btn-cancel {
                width: 100%;
                box-sizing: border-box;
                text-align: center;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <header class="page-header">
        <h1>🩸 Ajouter un donneur</h1>
        <p>Enregistrez un nouveau donneur dans la plateforme.</p>
    </header>

    <div class="card">

        <h2 class="card-title">Informations du donneur</h2>
        <p class="card-description">Complétez les informations suivantes pour créer son compte.</p>
        <% if (request.getAttribute("erreur") != null) { %>
        <div class="alert-danger">
            <%= request.getAttribute("erreur") %>
        </div>
        <% } %>
        <form action="<%= request.getContextPath() %>/donneurs"
              method="post">
            <input type="hidden" name="action" value="ajouter">
            <div class="form-grid">
                <div class="section-title">Informations personnelles</div>
                <div class="form-group">
                    <label for="nom">Nom</label>
                    <input type="text" id="nom" name="nom" placeholder="Saisir le nom" required>
                </div>
                <div class="form-group">
                    <label for="prenom">Prénom</label>
                    <input type="text" id="prenom" name="prenom"
                           placeholder="Saisir le prénom" required>
                </div>
                <div class="form-group">
                    <label for="dateNaissance">Date de naissance</label>
                    <input type="date" id="dateNaissance" name="dateNaissance" required>
                </div>
                <div class="form-group">
                    <label for="telephone">Téléphone</label>
                    <input type="tel" id="telephone" name="telephone" placeholder="Numéro de téléphone" required>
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
                    <input type="text" id="adresse" name="adresse" placeholder="Adresse du donneur (facultatif)">
                </div>
                <div class="section-title">Informations du compte</div>
                <div class="form-group">
                    <label for="email">Adresse e-mail</label>
                    <input type="email" id="email" name="email" placeholder="exemple@email.com" required>
                </div>

                <div class="form-group">
                    <label for="motDePasse">Mot de passe initial</label>
                    <input type="password" id="motDePasse" name="motDePasse"
                           placeholder="8 caractères minimum"
                           minlength="8" required>
                </div>

            </div>

            <div class="form-actions">
                <button type="submit" class="btn-submit">
                    Enregistrer le donneur
                </button>
                <a class="btn-cancel"
                   href="<%= request.getContextPath() %>/donneurs">Annuler</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>