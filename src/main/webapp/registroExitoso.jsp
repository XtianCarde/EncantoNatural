<%--
  Archivo: registroExitoso.jsp
  Ubicación: src/main/webapp/
  Propósito: Esta es la Vista de respuesta. Recibe el objeto Usuario
  desde el Servlet y lo muestra al usuario para confirmar el registro.
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="com.encantonatural.modelo.Usuario" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Registro Exitoso - Encanto Natural</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-white font-sans min-h-screen flex flex-col">

    <header class="flex justify-between items-center p-4 border-b">
        <div class="flex items-center gap-2">
            <img src="imgs/logo-hoja.png" alt="Encanto Natural Leaf Logo" class="h-10 w-10 object-contain" />
            <span class="text-green-900 font-bold text-xl">Encanto Natural</span>
        </div>
        <nav class="space-x-4 text-sm">
            <a href="CatalogEN.html" class="text-gray-700 hover:underline">Home</a>
            <a href="LoginEN.html" class="text-gray-700 hover:underline">Log In</a>
        </nav>
    </header>

    <main class="max-w-md mx-auto mt-10 p-6 shadow-md rounded-lg text-center flex-grow">

        <%--
          AQUÍ OCURRE LA MAGIA DEL JSP:
          1. Usamos un Scriptlet <% ... %> para escribir código Java.
          2. Obtenemos el atributo "usuarioRegistrado" que el Servlet nos envió.
          3. Lo "casteamos" (convertimos) de un simple Objeto a un objeto tipo Usuario.
        --%>
        <%
            Usuario usuario = (Usuario) request.getAttribute("usuarioRegistrado");
        %>

        <h1 class="text-2xl font-bold text-green-900 mb-6">¡Registro Exitoso!</h1>

        <p class="text-gray-700 mb-4">
            Bienvenido a Encanto Natural,

            <%--
              Usamos una Expresión JSP <%= ... %>
              Esto es un atajo para imprimir el valor de una variable Java en el HTML.
            --%>
            <strong><%= usuario.getName() %></strong>.
        </p>

        <p class="text-gray-600 mb-2">Tu cuenta ha sido creada con éxito.</p>
        <p class="text-gray-600 mb-6">
            Tu nombre de usuario es: <strong><%= usuario.getUsername() %></strong><br>
            Tu email registrado es: <strong><%= usuario.getEmail() %></strong>
        </p>

        <p class="text-gray-500 text-sm mb-6">
            (Simulación: Se ha enviado un correo de confirmación a
            <strong><%= usuario.getEmail() %></strong>)
        </p>

        <a href="/EncantoNatural/LoginEN.html" class="w-full bg-green-800 text-white py-2 rounded hover:bg-green-900">
            Ir a Iniciar Sesión (Log In)
        </a>
    </main>

    <footer class="bg-green-900 text-white text-sm mt-12 p-6">
        <div class="text-center mt-6">© 2025 Encanto Natural. All rights reserved.</div>
    </footer>

</body>
</html>