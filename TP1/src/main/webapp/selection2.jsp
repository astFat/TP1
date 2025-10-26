<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" errorPage="erreur.jsp"%>
<!DOCTYPE html>
<html>
<head>
    <title>EX4</title>
</head>
<body>
    <h1 align="center">Choisissez une couleur</h1>

    <form method="POST" action="selection2.jsp" align="center">
        <select name="couleur">
            <option value="Rouge">Rouge</option>
            <option value="Vert">Vert</option>
            <option value="Bleu">Bleu</option>
            <option value="Orange">Orange</option>
        </select>
        <input type="submit" value="Valider">
    </form>

    <%
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String couleur = request.getParameter("couleur");
            if (couleur != null) {
                if ("Orange".equalsIgnoreCase(couleur)) {
                    throw new RuntimeException("Cette couleur n'est pas belle");
                } else {
    %>
                <h3 align="center">Vous avez choisi la couleur <%= couleur %></h3>
    <%
                }
            }
        }
    %>
</body>
</html>
