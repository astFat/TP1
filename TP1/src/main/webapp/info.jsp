<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>TP1</title>
</head>
<body>
    <h1 align="center">Les informations du client</h1>

    <h5 align="center">Type mime de la requête : <%= request.getContentType() %></h5>
    <h5 align="center">Protocole de la requête : <%= request.getProtocol() %></h5>
    <h5 align="center">Adresse IP du client : <%= request.getRemoteAddr() %></h5>
    <h5 align="center">Nom du client : <%= request.getRemoteHost() %></h5>
    <h5 align="center">Nom du serveur qui a reçu la requête : <%= request.getServerName() %></h5>
    <h5 align="center">Port du serveur qui a reçu la requête : <%= request.getServerPort() %></h5>
    <h5 align="center">Scheme : <%= request.getScheme() %></h5>

    <h4 align="center">Liste des paramètres</h4>
    <%
        Enumeration<String> params = request.getParameterNames();
        while (params.hasMoreElements()) {
            String param = params.nextElement();
            String valeur = request.getParameter(param);
    %>
        <p align="center"><%= param %> : <%= valeur %></p>
    <%
        }
    %>
</body>
</html>




