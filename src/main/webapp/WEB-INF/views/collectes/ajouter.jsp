<%@ page contentType="text/html;charset=UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Ajouter une collecte</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        body {
            padding: 2rem;
            background: var(--color-bg, #f6f7f9);
            font-family: "Public Sans", Arial, sans-serif;
            color: var(--color-text, #1c2430);
        }

        /* Titre */
        h2 {
            max-width: 650px;
            margin: 0 auto 1.5rem;
            color: var(--color-primary, #9b1c2e);
            font-size: 1.7rem;
        }

        /* Formulaire */
        form {
            max-width: 650px;
            margin: 0 auto;
            padding: 2rem;
            background: var(--color-surface, #ffffff);
            border: 1px solid var(--color-border, #d9dde3);
            border-radius: 8px;
            box-shadow: 0 1px 2px rgba(28,36,48,.06),
                        0 4px 12px rgba(28,36,48,.05);
        }

        /* Labels */
        form label {
            display: block;
            margin-bottom: .5rem;
            color: var(--color-text, #1c2430);
            font-weight: 600;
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
            padding: .75rem;
            margin-bottom: 1.25rem;
            font: inherit;
            color: var(--color-text, #1c2430);
            background: white;
            border: 1px solid var(--color-border, #d9dde3);
            border-radius: 8px;
            transition: border-color .15s ease, box-shadow .15s ease;
        }

        form textarea {
            min-height: 110px;
            resize: vertical;
        }

        form input:focus,
        form textarea:focus {
            outline: none;
            border-color: #1d5f8a;
            box-shadow: 0 0 0 3px rgba(29,95,138,.12);
        }

        /* Bouton Ajouter */
        form button[type="submit"] {
            padding: .75rem 1.25rem;
            color: white;
            background: var(--color-primary, #9b1c2e);
            border: 1px solid var(--color-primary, #9b1c2e);
            border-radius: 8px;
            font: inherit;
            font-weight: 600;
            cursor: pointer;
            transition: .15s ease;
        }

        form button[type="submit"]:hover {
            background: var(--color-primary-hover, #7d1424);
            border-color: var(--color-primary-hover, #7d1424);
        }

        /* Bouton Retour */
        body > button {
            display: inline-flex;
            align-items: center;
            gap: .5rem;
            margin: 1.5rem 0 0 max(0px, calc((100% - 650px) / 2));
            padding: .75rem 1rem;
            color: var(--color-text, #1c2430);
            background: white;
            border: 1px solid var(--color-border, #d9dde3);
            border-radius: 8px;
            font: inherit;
            font-weight: 600;
            cursor: pointer;
            transition: .15s ease;
        }

        body > button:hover {
            color: var(--color-primary, #9b1c2e);
            background: var(--color-primary-soft, #f9e8ea);
            border-color: var(--color-primary, #9b1c2e);
        }

        /* Responsive */
        @media (max-width: 720px) {
            body {
                padding: 1rem;
            }

            form {
                padding: 1rem;
            }

            body > button {
                margin-left: 0;
            }

            form button[type="submit"] {
                width: 100%;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            * {
                transition: none !important;
            }
        }
    </style>
</head>
<body>

<h2>Ajouter une collecte</h2>

<form action="${pageContext.request.contextPath}/collectes"
      method="post">

    <input type="hidden" name="action" value="ajouter">

    <label>Nom de la collecte :</label>
    <input type="text" name="nom" required>
    <br><br>

    <label>Date de collecte :</label>
    <input type="date" name="dateCollecte" required>
    <br><br>

    <label>Heure de début :</label>
    <input type="time" name="heureDebut" required>
    <br><br>

    <label>Heure de fin :</label>
    <input type="time" name="heureFin" required>
    <br><br>

    <label>Lieu :</label>
    <input type="text" name="lieu" required>
    <br><br>

    <label>Capacité maximale :</label>
    <input type="number" name="capaciteMaximale"
           min="1" required>
    <br><br>
    <label>Description :</label>
    <textarea name="description"></textarea>
    <br><br>

    <button type="submit">Ajouter</button>

</form>
<button type="button" onclick="history.back()">
    <i class="fas fa-arrow-left"></i> Retour
</button>
</body>
</html>
