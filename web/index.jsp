<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Página JSP</title>
</head>
<body>
    <h1>¡Hola desde JSP!</h1>
    <p>Si ves este mensaje, tu servidor GlassFish y JSP funcionan correctamente 🎉</p>

    <p>Hoy es: <%= new java.util.Date() %></p>
</body>
</html>
