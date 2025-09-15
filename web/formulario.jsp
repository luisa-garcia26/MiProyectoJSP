<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Registro de Estudiante</title>
</head>
<body>
    <h2>Formulario de Estudiante</h2>
    <form action="resultado.jsp" method="post">
        Nombre: <input type="text" name="nombre" required><br><br>
        Fecha de nacimiento: <input type="date" name="fechaNacimiento" required><br><br>
        <input type="submit" value="Enviar">
    </form>
</body>
</html>

