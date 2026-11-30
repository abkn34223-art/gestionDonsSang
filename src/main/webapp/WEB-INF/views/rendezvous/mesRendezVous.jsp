<%@ page import="java.util.List" %>
<%@ page import="ma.ensa.model.RendezVous" %>
<%@ page import="ma.ensa.model.StatutRendezVous" %>
<%@ page contentType="text/html;charset=UTF-8"
         language="java"
         isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%List<RendezVous> rendezVousList = (List<RendezVous>) request.getAttribute("rendezVousList");
    String erreur = (String) request.getAttribute("erreur");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes rendez-vous</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <style>
        :root {
            --color-primary: #9b1c2e;
            --color-primary-hover: #7d1424;
            --color-primary-soft: #f9e8ea;
            --color-bg: #f6f7f9;
            --color-surface: #ffffff;
            --color-border: #d9dde3;
            --color-text: #1c2430;
            --color-text-muted: #5b6573;
            --color-success: #1f7a4d;
            --color-success-soft: #e3f4ea;
            --color-danger: #b42318;
            --color-danger-soft: #fde8e6;
            --color-info: #1d5f8a;
            --color-info-soft: #e1f0f9;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 30px 20px;
            font-family: "Public Sans", Arial, sans-serif;
            color: var(--color-text);
            background: var(--color-bg);
            line-height: 1.55;
        }

        /* Conteneur principal */
        .container {
            max-width: 1100px;
            margin: 30px auto;
            padding: 30px;
            background: var(--color-surface);
            border: 1px solid var(--color-border);
            border-radius: 8px;
            box-shadow: 0 1px 2px rgba(28,36,48,.06),
                        0 4px 12px rgba(28,36,48,.05);
        }

        /* En-tête */
        .page-title {
            margin: 0;
            color: var(--color-primary);
            font-size: 26px;
            font-weight: 700;
        }

        /* Boutons */
        .btn {
            display: inline-block;
            padding: 10px 16px;
            border-radius: 8px;
            font-weight: 600;
            text-decoration: none;
            transition: background .2s ease;
        }

        .btn-primary {
            color: white !important;
            background: var(--color-primary) !important;
            border: 1px solid var(--color-primary) !important;
        }

        .btn-primary:hover {
            background: var(--color-primary-hover) !important;
            border-color: var(--color-primary-hover) !important;
        }

        .btn-danger {
            color: white !important;
            background: var(--color-danger) !important;
            border: 1px solid var(--color-danger) !important;
        }

        .btn-danger:hover {
            background: #8f1c12 !important;
        }

        /* Tableau */
        .table-container {
            overflow-x: auto;
            padding: 18px;
            background: var(--color-surface);
            border: 1px solid var(--color-border);
            border-radius: 8px;
        }

        .table {
            width: 100%;
            margin-bottom: 0;
            color: var(--color-text);
            text-align: center;
            vertical-align: middle;
            border-color: var(--color-border);
        }

        .table thead th {
            padding: 15px 12px;
            color: var(--color-text);
            background: var(--color-primary-soft);
            font-weight: 700;
            white-space: nowrap;
            border-bottom: 2px solid var(--color-border);
        }

        .table tbody td {
            padding: 14px 12px;
        }

        .table tbody tr:hover {
            background: #fcf4f5;
        }

        /* Badges de statut */
        .badge {
            display: inline-block;
            padding: 7px 11px;
            border-radius: 5px;
            font-size: 13px;
            font-weight: 600;
        }

        .bg-warning {
            background: #fff3d6 !important;
            color: #8a5a00 !important;
        }

        .bg-success {
            background: var(--color-success-soft) !important;
            color: var(--color-success) !important;
        }

        .bg-danger {
            background: var(--color-danger-soft) !important;
            color: var(--color-danger) !important;
        }

        .bg-primary {
            background: var(--color-primary-soft) !important;
            color: var(--color-primary) !important;
        }

        /* Alertes */
        .alert {
            padding: 14px 18px;
            border-radius: 8px;
            border-left: 4px solid currentColor;
        }

        .alert-danger {
            color: var(--color-danger);
            background: var(--color-danger-soft);
            border-color: var(--color-danger);
        }

        .alert-info {
            color: var(--color-info);
            background: var(--color-info-soft);
            border-color: var(--color-info);
        }

        /* Bouton retour */
        .btn-retour {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin: 0 0 20px  max(20px, calc((100% - 1100px) / 2));
            padding: 10px 18px;
            color: var(--color-text);
            background: white;
            border: 1px solid var(--color-border);
            border-radius: 8px;
            font-family: inherit;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all .2s ease;
        }

        .btn-retour:hover {
            color: var(--color-primary);
            background: var(--color-primary-soft);
            border-color: var(--color-primary);
        }

        /* Responsive */
        @media (max-width: 768px) {
            body {
                padding: 10px;
            }

            .container {
                margin: 10px auto;
                padding: 18px;
            }

            .page-title {
                font-size: 21px;
            }

            .d-flex {
                flex-wrap: wrap;
                gap: 15px;
            }

            .table {
                white-space: nowrap;
            }

            .btn-retour {
                margin-left: 10px;
            }
        }
    </style>
    </head>
<body>
<div class="container">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="page-title">Mes rendez-vous</h2>
        <a href="<%= request.getContextPath() %>/rendezvous?action=ajouter"
           class="btn btn-primary">
            + Demander un rendez-vous
        </a>
    </div>
    <% if (erreur != null) { %>
        <div class="alert alert-danger">
            <%= erreur %>
        </div>
    <% } %>
    <div class="table-container">
        <% if (rendezVousList == null || rendezVousList.isEmpty()) { %>
            <div class="alert alert-info text-center mb-0">
                Vous n'avez pas encore de rendez-vous.
            </div>
        <% } else { %>
            <div class="table-responsive">
                <table class="table table-bordered table-hover align-middle">
                    <thead class="table-light">
                    <tr>
                        <th>ID</th>
                        <th>Date de collecte</th>
                        <th>Lieu</th>
                        <th>Heure du rendez-vous</th>
                        <th>Date de demande</th>
                        <th>Statut</th>
                        <th>Action</th>
                    </tr>
                    </thead>
                    <tbody>
                    <% for (RendezVous rdv : rendezVousList) { %>
                        <tr>
                            <td><%= rdv.getId() %></td>
                            <td>
                                <%= rdv.getCollecte() != null
                                    ? rdv.getCollecte().getDateCollecte()
                                    : "Non disponible" %>
                            </td>
                            <td>
                                <%= rdv.getCollecte() != null
                                    ? rdv.getCollecte().getLieu()
                                    : "Non disponible" %>
                            </td>
                            <td><%= rdv.getHeure() %></td>
                            <td><%= rdv.getDateDemande() %></td>
                            <td>
                                <% StatutRendezVous statut = rdv.getStatut();
                                    if (statut == StatutRendezVous.EN_ATTENTE) {%>
                                    <span class="badge bg-warning text-dark">
                                        En attente
                                    </span>
                                <% } else if (statut == StatutRendezVous.CONFIRME) { %>
                                    <span class="badge bg-success">
                                        Confirmé
                                    </span>
                                <% } else if (statut == StatutRendezVous.ANNULE) { %>
                                    <span class="badge bg-danger">
                                        Annulé
                                    </span>
                                <% } else if (statut == StatutRendezVous.EFFECTUE) { %>
                                    <span class="badge bg-primary">
                                        Effectué
                                    </span>
                                <% } %>
                            </td>
                            <td>
                                <% if (statut == StatutRendezVous.EN_ATTENTE
                                      || statut == StatutRendezVous.CONFIRME) { %>
                                    <form action="<%= request.getContextPath() %>/rendezvous"
                                          method="post"
                                          onsubmit="return confirm('Voulez-vous vraiment annuler ce rendez-vous ?');">
                                        <input type="hidden" name="action" value="annuler">
                                        <input type="hidden" name="id"
                                               value="<%= rdv.getId() %>">
                                        <button type="submit" class="btn btn-sm btn-danger">
                                            Annuler
                                        </button>
                                    </form>
                                <% } else { %>
                                    <span class="text-muted">Aucune action</span>
                                <% } %>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        <% } %>
    </div>
</div>
<button type="button"
        class="btn-retour"
        onclick="history.back()">
    <span>←</span>
    Retour
</button>
</body>
</html>
