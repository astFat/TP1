<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
    <title>Erreur</title>
</head>
<body>
    <h1 align="center" style="color:red;">Erreur rencontrée</h1>
    <h3 align="center"><%= exception.getMessage() %></h3>
</body>
</html>
