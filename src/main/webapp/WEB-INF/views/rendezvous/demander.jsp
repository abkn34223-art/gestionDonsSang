<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Demander un rendez-vous</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        /* Page */
        body {
            padding: 2rem 1rem;
            background: var(--color-bg, #f6f7f9);
            font-family: "Public Sans", Arial, sans-serif;
            color: var(--color-text, #1c2430);
        }

        /* Titre */
        h1 {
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
            font-weight: 600;
            color: var(--color-text, #1c2430);
        }

        /* Liste et champ heure */
        form select,
        form input[type="time"] {
            display: block;
            width: 100%;
            box-sizing: border-box;
            padding: .75rem;
            margin-bottom: 1.5rem;
            font: inherit;
            color: var(--color-text, #1c2430);
            background: white;
            border: 1px solid var(--color-border, #d9dde3);
            border-radius: 8px;
        }

        form select:focus,
        form input[type="time"]:focus {
            outline: none;
            border-color: #1d5f8a;
            box-shadow: 0 0 0 3px rgba(29,95,138,.12);
        }

        /* Message */
        form p {
            padding: .75rem 1rem;
            color: var(--color-danger, #b42318) !important;
            background: var(--color-danger-soft, #fde8e6);
            border-left: 4px solid var(--color-danger, #b42318);
            border-radius: 8px;
        }

        /* Boutons */
        form button {
            padding: .75rem 1rem;
            font: inherit;
            font-weight: 600;
            border-radius: 8px;
            cursor: pointer;
            transition: .15s ease;
        }

        /* Bouton demander */
        form button[type="submit"] {
            color: white;
            background: var(--color-primary, #9b1c2e);
            border: 1px solid var(--color-primary, #9b1c2e);
        }

        form button[type="submit"]:hover {
            background: var(--color-primary-hover, #7d1424);
        }

        /* Bouton retour */
        form button[type="button"] {
            margin-left: .5rem;
            color: var(--color-text, #1c2430);
            background: white;
            border: 1px solid var(--color-border, #d9dde3);
        }

        form button[type="button"]:hover {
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

            form button {
                width: 100%;
                margin: .25rem 0;
            }

            form button[type="button"] {
                margin-left: 0;
            }
        }
    </style>
</head>
<body>
<h1>Demander un rendez-vous</h1>

<form action="${pageContext.request.contextPath}/rendezvous"
      method="post">
    <input type="hidden" name="action" value="demander">
    <label>Choisir une collecte :</label>
    <c:if test="${empty collectes}">
        <p style="color:red;">Aucune collecte reçue par la page.</p>
    </c:if>
    <select name="idCollecte" required>
        <option value="">Sélectionner une collecte</option>
        <c:forEach items="${collectes}" var="c">
            <option value="${c.id}">
                ID : ${c.id} - ${c.nom} - ${c.lieu} - ${c.dateCollecte}
            </option>
        </c:forEach>
    </select>
    <br><br>
    <label>Heure souhaitée :</label>
    <input type="time" name="heure" required>
    <br><br>
    <button type="submit">Demander un rendez-vous</button>
    <button type="button" onclick="history.back()">
        <i class="fas fa-arrow-left"></i> Retour
    </button>
</form>
</body>
</html>