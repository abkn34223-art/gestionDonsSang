<%@ page contentType="text/html;charset=UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Modifier une collecte</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>/* Style général */
           body {
               font-family: "Public Sans", Arial, sans-serif;
               background: #f6f7f9;
               color: #1c2430;
               margin: 0;
               padding: 2rem 1rem;
           }

           /* Titre */
           h2 {
               max-width: 650px;
               margin: 0 auto 1.5rem;
               color: #9b1c2e;
               text-align: center;
               font-size: 1.7rem;
           }

           /* Formulaire */
           form {
               max-width: 650px;
               margin: 0 auto;
               padding: 2rem;
               background: #ffffff;
               border: 1px solid #d9dde3;
               border-radius: 8px;
               box-shadow: 0 1px 2px rgba(28, 36, 48, 0.06),
                           0 4px 12px rgba(28, 36, 48, 0.05);
           }

           /* Labels */
           form label {
               display: block;
               margin-bottom: 0.5rem;
               font-weight: 600;
               color: #1c2430;
           }

           /* Champs */
           form input[type="text"],
           form input[type="date"],
           form input[type="time"],
           form input[type="number"],
           form textarea {
               display: block;
               width: 100%;
               box-sizing: border-box;
               padding: 0.75rem;
               margin-bottom: 1rem;
               border: 1px solid #d9dde3;
               border-radius: 6px;
               background: #fff;
               color: #1c2430;
               font-size: 0.95rem;
               outline: none;
               transition: border-color 0.2s, box-shadow 0.2s;
           }

           /* Focus */
           form input:focus,
           form textarea:focus {
               border-color: #9b1c2e;
               box-shadow: 0 0 0 3px rgba(155, 28, 46, 0.12);
           }

           /* Description */
           form textarea {
               min-height: 110px;
               resize: vertical;
           }

           /* Bouton Enregistrer */
           form button[type="submit"] {
               display: block;
               width: 100%;
               padding: 0.85rem 1rem;
               margin-top: 1rem;
               background: #9b1c2e;
               color: white;
               border: none;
               border-radius: 8px;
               font-size: 1rem;
               font-weight: 600;
               cursor: pointer;
               transition: background 0.2s;
           }

           form button[type="submit"]:hover {
               background: #7d1424;
           }

           /* Bouton Retour */
           body > button {
               display: block;
               max-width: 650px;
               width: 100%;
               box-sizing: border-box;
               margin: 1rem auto 0;
               padding: 0.75rem 1rem;
               background: white;
               color: #9b1c2e;
               border: 1px solid #9b1c2e;
               border-radius: 8px;
               font-size: 0.95rem;
               font-weight: 600;
               cursor: pointer;
               transition: background 0.2s, color 0.2s;
           }

           body > button:hover {
               background: #9b1c2e;
               color: white;
           }

           /* Responsive */
           @media (max-width: 720px) {
               body {
                   padding: 1rem;
               }

               form {
                   padding: 1.25rem;
               }

               h2 {
                   font-size: 1.4rem;
               }
           }</style>
</head>
<body>

<h2>Modifier une collecte</h2>

<form action="${pageContext.request.contextPath}/collectes"
      method="post">

    <input type="hidden" name="action" value="modifier">
    <input type="hidden" name="id" value="${collecte.id}">

    <label>Nom :</label>
    <input type="text" name="nom"
           value="${collecte.nom}" required>
    <br><br>

    <label>Date :</label>
    <input type="date" name="dateCollecte"
           value="${collecte.dateCollecte}" required>
    <br><br>

    <label>Heure début :</label>
    <input type="time" name="heureDebut"
           value="${collecte.heureDebut}" required>
    <br><br>

    <label>Heure fin :</label>
    <input type="time" name="heureFin"
           value="${collecte.heureFin}" required>
    <br><br>

    <label>Lieu :</label>
    <input type="text" name="lieu"
           value="${collecte.lieu}" required>
    <br><br>

    <label>Capacité :</label>
    <input type="number" name="capaciteMaximale"
           value="${collecte.capaciteMaximale}"
           min="1" required>
    <br><br>

    <label>Description :</label>
    <textarea name="description">${collecte.description}</textarea>
    <br><br>

    <button type="submit">Enregistrer les modifications</button>

</form>
<button type="button" onclick="history.back()">
    <i class="fas fa-arrow-left"></i> Retour
</button>
</body>
</html>
