<%@ page contentType="text/html;charset=UTF-8" isELIgnored="false" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des rendez-vous</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        /* Page */
        body {
            padding: 2rem;
            background: var(--color-bg, #f6f7f9);
            font-family: "Public Sans", Arial, sans-serif;
            color: var(--color-text, #1c2430);
        }

        .container {
            max-width: 1100px;
            margin: 0 auto;
        }

        /* Titre */
        h1 {
            color: var(--color-primary, #9b1c2e);
            font-size: 1.7rem;
            margin-bottom: .5rem;
        }

        .description {
            color: var(--color-text-muted, #5b6573);
            margin-bottom: 1.5rem;
        }

        /* Tableau */
        table {
            width: 100%;
            border-collapse: collapse;
            background: var(--color-surface, #fff);
            border: 1px solid var(--color-border, #d9dde3);
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 1px 2px rgba(28,36,48,.06),
                        0 4px 12px rgba(28,36,48,.05);
        }

        th,
        td {
            padding: .85rem 1rem;
            text-align: center;
            vertical-align: middle;
            border-bottom: 1px solid var(--color-border, #d9dde3);
        }

        th {
            background: var(--color-primary-soft, #f9e8ea);
            color: var(--color-text, #1c2430);
            font-weight: 600;
            white-space: nowrap;
        }

        tbody tr:hover {
            background: var(--color-primary-soft, #f9e8ea);
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        /* Statuts */
        .statut {
            display: inline-block;
            padding: .3rem .6rem;
            border-radius: 4px;
            font-size: .85rem;
            font-weight: 600;
            white-space: nowrap;
        }

        .attente {
            background: var(--color-warning-soft, #fff3d6);
            color: var(--color-warning, #8a5a00);
        }

        .confirme {
            background: var(--color-success-soft, #e3f4ea);
            color: var(--color-success, #1f7a4d);
        }

        .annule {
            background: var(--color-danger-soft, #fde8e6);
            color: var(--color-danger, #b42318);
        }

        .effectue {
            background: var(--color-primary-soft, #f9e8ea);
            color: var(--color-primary, #9b1c2e);
        }

        /* Actions */
        .actions {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            align-items: center;
            gap: .5rem;
        }

        .actions form {
            margin: 0;
        }

        .actions button {
            padding: .5rem .75rem;
            border: 1px solid transparent;
            border-radius: 8px;
            font: inherit;
            font-size: .85rem;
            font-weight: 600;
            cursor: pointer;
            transition: .15s ease;
        }

        /* Confirmer */
        .btn-confirmer {
            color: white;
            background: var(--color-success, #1f7a4d);
        }

        .btn-confirmer:hover {
            background: #165d3a;
        }

        /* Annuler */
        .btn-annuler {
            color: white;
            background: var(--color-danger, #b42318);
        }

        .btn-annuler:hover {
            background: #8f1c12;
        }

        /* Effectué */
        .btn-effectue {
            color: white;
            background: var(--color-primary, #9b1c2e);
        }

        .btn-effectue:hover {
            background: var(--color-primary-hover, #7d1424);
        }

        /* Formulaires d'action */
        .actions form button {
            margin: 0;
        }

        /* Message vide */
        .message-vide {
            padding: 2rem !important;
            color: var(--color-text-muted, #5b6573);
            text-align: center;
            background: var(--color-bg, #f6f7f9);
        }

        /* Bouton retour */
        .container > button {
            display: inline-flex;
            align-items: center;
            gap: .5rem;
            margin-top: 1.5rem;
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

        .container > button:hover {
            color: var(--color-primary, #9b1c2e);
            background: var(--color-primary-soft, #f9e8ea);
            border-color: var(--color-primary, #9b1c2e);
        }

        /* Responsive */
        @media (max-width: 720px) {
            body {
                padding: 1rem;
            }

            .container {
                overflow-x: auto;
            }

            table {
                min-width: 900px;
            }

            .actions {
                flex-direction: column;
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
<div class="container">
    <h1>Gestion des rendez-vous</h1>
    <p class="description">
        Consultez et gérez les rendez-vous des donneurs.
    </p>
    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Donneur</th>
            <th>Collecte</th>
            <th>Date de demande</th>
            <th>Date de collecte</th>
            <th>Heure</th>
            <th>Statut</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="rendezVous" items="${rendezVousList}">
            <tr>
                <td>${rendezVous.id}</td>
                <td>${rendezVous.donneur.utilisateur.nom}
                    ${rendezVous.donneur.utilisateur.prenom}</td>
                <td>${rendezVous.collecte.nom}</td>
                <td>${rendezVous.dateDemande}</td>
                <td>${rendezVous.collecte.dateCollecte}</td>
                <td>${rendezVous.heure}</td>
                <td>
                    <c:choose>
                        <c:when test="${rendezVous.statut == 'EN_ATTENTE'}">
                            <span class="statut attente">En attente</span>
                        </c:when>
                        <c:when test="${rendezVous.statut == 'CONFIRME'}">
                            <span class="statut confirme">Confirmé</span>
                        </c:when>
                        <c:when test="${rendezVous.statut == 'ANNULE'}">
                            <span class="statut annule">Annulé</span>
                        </c:when>
                        <c:when test="${rendezVous.statut == 'EFFECTUE'}">
                            <span class="statut effectue">Effectué</span>
                        </c:when>
                    </c:choose>
                </td>
                <td>
                    <div class="actions">
                        <c:if test="${rendezVous.statut == 'EN_ATTENTE'}">
                            <form action="${pageContext.request.contextPath}/rendezvous"
                                  method="post">
                                <input type="hidden" name="action"
                                       value="confirmer">
                                <input type="hidden" name="id"
                                       value="${rendezVous.id}">
                                <button type="submit" class="btn-confirmer">
                                    Confirmer
                                </button>
                            </form>
                        </c:if>
                        <c:if test="${rendezVous.statut == 'EN_ATTENTE'
                                      || rendezVous.statut == 'CONFIRME'}">
                            <form action="${pageContext.request.contextPath}/rendezvous"
                                  method="post"
                                  onsubmit="return confirm('Voulez-vous vraiment annuler ce rendez-vous ?');">
                                <input type="hidden" name="action"
                                       value="annuler">
                                <input type="hidden" name="id"
                                       value="${rendezVous.id}">
                                <button type="submit" class="btn-annuler">
                                    Annuler
                                </button>
                            </form>
                        </c:if>
                        <c:if test="${rendezVous.statut == 'CONFIRME'}">
                            <form action="${pageContext.request.contextPath}/rendezvous"
                                  method="post">
                                <input type="hidden" name="action"
                                       value="effectuer">
                                <input type="hidden" name="id"
                                       value="${rendezVous.id}">
                                <button type="submit" class="btn-effectue">
                                    Effectué
                                </button>
                            </form>
                        </c:if>
                    </div>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty rendezVousList}">
            <tr>
                <td colspan="8" class="message-vide">
                    Aucun rendez-vous n'est disponible.
                </td>
            </tr>
        </c:if>
        </tbody>
    </table>
    <button type="button" onclick="history.back()">
        <i class="fas fa-arrow-left"></i> Retour
    </button>
</div>
</body>
</html>
