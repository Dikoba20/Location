<%@ page import="java.util.List, com.locationapp.entity.Payment" %>

<h2>Gestion des paiements</h2>

<table border="1" width="100%">
    <tr>
        <th>ID</th>
        <th>Montant</th>
        <th>Méthode</th>
        <th>Transaction ID</th>
        <th>Date Paiement</th>
        <th>Rental ID</th>
    </tr>

<%
    List<Payment> payments = (List<Payment>) request.getAttribute("payments");
    if (payments != null && !payments.isEmpty()) {
        for (Payment p : payments) {
%>
    <tr>
        <td><%= p.getId() != null ? p.getId() : "N/A" %></td>
        <td><%= p.getMontant() != null ? p.getMontant() : "N/A" %></td>
        <td><%= p.getMethode() != null ? p.getMethode() : "N/A" %></td>
        <td><%= p.getTransaction_id() != null ? p.getTransaction_id() : "N/A" %></td>
        <td><%= p.getDate_paiement() != null ? p.getDate_paiement() : "N/A" %></td>
        <td><%= (p.getRental() != null && p.getRental().getId() != null) ? p.getRental().getId() : "N/A" %></td>
    </tr>
<%
        }
    } else {
%>
    <tr>
        <td colspan="6" style="text-align:center;">Aucun paiement trouvé</td>
    </tr>
<%
    }
%>
</table>
