<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>EX2</title>
</head>
<body>
    <h1 align="center">Calculette en JSP</h1>
    <form method="GET" action="calculette.jsp" align="center">
        <input type="text" name="a" placeholder="Premier nombre" required>
        <input type="text" name="b" placeholder="Deuxième nombre" required>

        <select name="op">
            <option value="add">Addition (+)</option>
            <option value="sub">Soustraction (-)</option>
            <option value="mul">Multiplication (×)</option>
            <option value="div">Division (/)</option>
        </select>
        <input type="submit" value="Calculer">
    </form>

    <%
        String n1 = request.getParameter("a");
        String n2 = request.getParameter("b");
        String op = request.getParameter("op");

        if (n1 != null && n2 != null && op != null) {
            try {
                double a = Double.parseDouble(n1);
                double b = Double.parseDouble(n2);
                double result = 0;

                switch (op) {
                    case "add": result = a + b; break;
                    case "sub": result = a - b; break;
                    case "mul": result = a * b; break;
                    case "div": 
                        if (b != 0) result = a / b; 
                        else out.println("<p align='center' style='color:red;'>Erreur</p>");
                        break;
                }
    %>
                <h3 align="center">Résultat = <%= result %></h3>
    <%
            } catch (NumberFormatException e) {
                out.println("<p align='center' style='color:red;'>Veuillez entrer seulement des nombres .</p>");
            }
        }
    %>
</body>
</html>
