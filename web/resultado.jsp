<%@ page import="modelo.Estudiante" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Resultado</title>
</head>
<body>
<jsp:useBean id="est" class="modelo.Estudiante" scope="session" />
<%
    String nombre = request.getParameter("nombre");
    String fechaStr = request.getParameter("fechaNacimiento");

    if (nombre != null && fechaStr != null) {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
        LocalDate fecha = LocalDate.parse(fechaStr, formatter);
        est.setNombre(nombre);
        est.setFechaNacimiento(fecha);
    }

    int hora = java.time.LocalTime.now().getHour();
    String saludo;
    if (hora < 12) {
        saludo = "Buenos días";
    } else if (hora < 18) {
        saludo = "Buenas tardes";
    } else {
        saludo = "Buenas noches";
    }
%>

    <h2><%= saludo %>, <%= est.getNombre() %>!</h2>
    <p>Tu edad es: <%= est.getEdad() %> años.</p>

</body>
</html>
