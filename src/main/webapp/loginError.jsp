<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Error de Login - Encanto Natural</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
      body { display: flex; flex-direction: column; min-height: 100vh; }
      main { flex-grow: 1; }
    </style>
</head>
<body class="bg-white font-sans">

    <header class="flex justify-between items-center p-4 border-b">
       </header>

    <main class="max-w-md mx-auto mt-10 p-6 text-center shadow-md rounded-lg">
        <h1 class="text-3xl font-bold text-red-700 mb-6">
            Error de Autenticación
        </h1>
        <p class="text-gray-700">El email o la contraseña que ingresaste son incorrectos.</p>

        <a href="LoginEN.html" class="mt-6 inline-block bg-gray-800 text-white py-2 px-4 rounded hover:bg-gray-900">
            Intentar de Nuevo
        </a>
    </main>

    <footer class="bg-green-900 text-white text-sm mt-12 p-6">
       </footer>
</body>
</html>