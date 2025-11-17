<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.encantonatural.modelo.Usuario" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Bienvenido - Encanto Natural</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
      body { display: flex; flex-direction: column; min-height: 100vh; }
      main { flex-grow: 1; }
    </style>
</head>
<body class="bg-white font-sans">

    <%
        // A diferencia del registro (request), leemos el atributo de la SESIÓN.
        Usuario usuario = (Usuario) session.getAttribute("usuarioLogueado");

        // Seguridad: Si no hay usuario en sesión, no debería estar aquí.
        if (usuario == null) {
            response.sendRedirect("LoginEN.html");
            return;
        }
    %>

    <header class="flex justify-between items-center p-4 border-b">
       </header>

    <main class="max-w-md mx-auto mt-10 p-6 text-center">
        <h1 class="text-3xl font-bold text-green-900 mb-6">
            ¡Bienvenido de nuevo, <%= usuario.getName() %>!
        </h1>
        <p class="text-gray-700">Has iniciado sesión correctamente.</p>
        <p class="text-gray-600 mt-4">
            Tu email: <strong><%= usuario.getEmail() %></strong>
        </p>

        <a href="CatalogoController" class="mt-6 inline-block bg-green-800 text-white py-2 px-4 rounded hover:bg-green-900">
            Ir al Catálogo de Productos
        </a>
    </main>

    <footer class="bg-green-900 text-white text-sm mt-12 p-6">
       </footer>

</body>
</html>