<%@ page contentType="text/html;charset=UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Liste des collectes</title>

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.1/css/all.min.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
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
        h2 {
            color: var(--color-primary, #9b1c2e);
            font-size: 1.7rem;
            margin-bottom: 1.5rem;
        }

        /* Messages de succès */
        .message {
            padding: .75rem 1rem;
            margin-bottom: 1rem;
            color: var(--color-success, #1f7a4d);
            background: var(--color-success-soft, #e3f4ea);
            border-left: 4px solid var(--color-success, #1f7a4d);
            border-radius: 8px;
        }

        /* Bouton Ajouter */
        .btn-ajouter {
            display: inline-flex;
            align-items: center;
            gap: .5rem;
            margin-bottom: 1.5rem;
            padding: .75rem 1rem;
            color: white;
            background: var(--color-primary, #9b1c2e);
            border: 1px solid var(--color-primary, #9b1c2e);
            border-radius: 8px;
            font-weight: 600;
            text-decoration: none;
            transition: .15s ease;
        }

        .btn-ajouter:hover {
            color: white;
            background: var(--color-primary-hover, #7d1424);
        }

        /* Tableau */
        table {
            width: 100%;
            border-collapse: collapse;
            background: var(--color-surface, #fff);
            border: 1px solid var(--color-border, #d9dde3);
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
            color: var(--color-text, #1c2430);
            background: var(--color-primary-soft, #f9e8ea);
            font-weight: 600;
            white-space: nowrap;
        }

        tbody tr:hover {
            background: var(--color-primary-soft, #f9e8ea);
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        /* Tableau vide */
        .vide {
            padding: 2rem !important;
            color: var(--color-text-muted, #5b6573);
            background: var(--color-bg, #f6f7f9);
            text-align: center;
        }

        /* Actions */
        .actions {
            white-space: nowrap;
        }

        .actions form {
            display: inline-block;
            margin: 0;
        }

        .actions button,
        .icon-btn {
            display: inline-flex;
            justify-content: center;
            align-items: center;
            min-width: 36px;
            min-height: 36px;
            padding: .5rem;
            margin: 2px;
            border: 1px solid transparent;
            border-radius: 6px;
            font: inherit;
            cursor: pointer;
            text-decoration: none;
            transition: .15s ease;
        }

        /* Modifier */
        .modifier {
            color: #1d5f8a;
            background: #e1f0f9;
        }

        .modifier:hover {
            background: #c8e3f3;
        }

        /* Terminer */
        .actions button:not(.annuler):not(.supprimer) {
            color: white;
            background: var(--color-success, #1f7a4d);
        }

        .actions button:not(.annuler):not(.supprimer):hover {
            background: #165d3a;
        }

        /* Annuler */
        .annuler {
            color: white;
            background: var(--color-warning, #8a5a00);
        }

        .annuler:hover {
            background: #704900;
        }

        /* Supprimer */
        .supprimer {
            color: white;
            background: var(--color-danger, #b42318);
        }

        .supprimer:hover {
            background: #8f1c12;
        }

        /* Demander un rendez-vous */
        .rendezvous {
            display: inline-flex;
            align-items: center;
            gap: .4rem;
            padding: .55rem .75rem;
            color: white;
            background: var(--color-primary, #9b1c2e);
            border-radius: 6px;
            font-size: .85rem;
            font-weight: 600;
            text-decoration: none;
            transition: .15s ease;
        }

        .rendezvous:hover {
            color: white;
            background: var(--color-primary-hover, #7d1424);
        }

        /* Bouton Retour */
        body > button {
            display: inline-flex;
            align-items: center;
            gap: .5rem;
            margin: 1.5rem 0 0 max(0px, calc((100% - 1100px) / 2));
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

            .container {
                overflow-x: auto;
            }

            table {
                min-width: 850px;
            }

            body > button {
                margin-left: 0;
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

    <h2>
        <i class="fas fa-hand-holding-medical"></i>
        Liste des collectes
    </h2>

    <c:if test="${param.success == 'ajout'}">
        <div class="message">Collecte ajoutée avec succès.</div>
    </c:if>

    <c:if test="${param.success == 'modification'}">
        <div class="message">Collecte modifiée avec succès.</div>
    </c:if>

    <c:if test="${param.success == 'annulation'}">
        <div class="message">Collecte annulée avec succès.</div>
    </c:if>

    <c:if test="${param.success == 'suppression'}">
        <div class="message">Collecte supprimée avec succès.</div>
    </c:if>

    <!-- Bouton réservé à l'administrateur -->
    <c:if test="${sessionScope.utilisateur.role == 'ADMIN'}">
        <a class="btn-ajouter"
           href="${pageContext.request.contextPath}/collectes?action=ajouter">
            <i class="fas fa-plus"></i>
            Ajouter une collecte
        </a>
    </c:if>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Date</th>
            <th>Heure début</th>
            <th>Heure fin</th>
            <th>Lieu</th>
            <th>Capacité</th>
            <th>Statut</th>
            <th>Actions</th>
        </tr>
        </thead>

        <tbody>

        <c:choose>
            <c:when test="${empty collectes}">
                <tr>
                    <td colspan="8" class="vide">
                        Aucune collecte trouvée.
                    </td>
                </tr>
            </c:when>

            <c:otherwise>
                <c:forEach var="collecte" items="${collectes}">
                    <tr>
                        <td>${collecte.id}</td>
                        <td>${collecte.dateCollecte}</td>
                        <td>${collecte.heureDebut}</td>
                        <td>${collecte.heureFin}</td>
                        <td>${collecte.lieu}</td>
                        <td>${collecte.capaciteMaximale}</td>
                        <td>${collecte.statut}</td>

                        <td class="actions">

                            <!-- Actions ADMIN -->
                            <c:if test="${sessionScope.utilisateur.role == 'ADMIN'}">

                                <!-- Modifier -->
                                <a class="icon-btn modifier"
                                   title="Modifier"
                                   href="${pageContext.request.contextPath}/collectes?action=modifier&id=${collecte.id}">
                                    <i class="fas fa-edit"></i>
                                </a>

                                <!-- Terminer -->
                                <c:if test="${collecte.statut == 'PLANIFIEE'}">
                                    <form action="${pageContext.request.contextPath}/collectes"
                                          method="post"
                                          style="display:inline;">

                                        <input type="hidden" name="action" value="terminer">
                                        <input type="hidden" name="id" value="${collecte.id}">

                                        <button type="submit"
                                                title="Marquer comme terminée"
                                                onclick="return confirm('Terminer cette collecte ?');">
                                            ✓
                                        </button>
                                    </form>
                                </c:if>

                                <!-- Annuler -->
                                <c:if test="${collecte.statut == 'PLANIFIEE'}">
                                    <form action="${pageContext.request.contextPath}/collectes"
                                          method="post"
                                          style="display:inline;"
                                          onsubmit="return confirm('Voulez-vous annuler cette collecte ?');">

                                        <input type="hidden" name="action" value="annuler">
                                        <input type="hidden" name="id" value="${collecte.id}">

                                        <button type="submit"
                                                class="icon-btn annuler"
                                                title="Annuler">
                                            <i class="fas fa-ban"></i>
                                        </button>
                                    </form>
                                </c:if>

                                <!-- Supprimer -->
                                <form action="${pageContext.request.contextPath}/collectes"
                                      method="post"
                                      style="display:inline;"
                                      onsubmit="return confirm('Voulez-vous vraiment supprimer cette collecte ?');">

                                    <input type="hidden" name="action" value="supprimer">
                                    <input type="hidden" name="id" value="${collecte.id}">

                                    <button type="submit"
                                            class="icon-btn supprimer"
                                            title="Supprimer">
                                        <i class="fas fa-trash-alt"></i>
                                    </button>
                                </form>

                            </c:if>

                            <!-- Action DONNEUR -->
                            <c:if test="${sessionScope.utilisateur.role == 'DONNEUR'}">

                                <c:if test="${collecte.statut == 'PLANIFIEE'}">
                                    <a class="rendezvous"
                                       href="${pageContext.request.contextPath}/rendezvous?action=ajouter&idCollecte=${collecte.id}">
                                        <i class="fas fa-calendar-plus"></i>
                                        Demander un rendez-vous
                                    </a>
                                </c:if>

                            </c:if>

                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>

        </tbody>
    </table>

</div>
<button type="button" onclick="history.back()">
    <i class="fas fa-arrow-left"></i> Retour
</button>
</body>
</html>