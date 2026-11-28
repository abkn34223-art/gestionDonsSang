<%@ page contentType="text/html;charset=UTF-8" isELIgnored="false" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des rendez-vous</title>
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
