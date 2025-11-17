<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.encantonatural.modelo.Producto" %>
<%@ page import="java.text.NumberFormat" %>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Mi Carrito - Encanto Natural</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <style>
    body { display: flex; flex-direction: column; min-height: 100vh; }
    main { flex-grow: 1; }
  </style>
</head>
<body class="bg-gray-100 font-sans">

  <header class="flex justify-between items-center p-4 border-b bg-white">
    <div class="flex items-center gap-2">
      <img src="imgs/logo-hoja.png" alt="Logo" class="h-10 w-10 object-contain" />
      <span class="text-green-900 font-bold text-xl">Encanto Natural</span>
    </div>
    <nav class="space-x-4 text-sm">
      <a href="LoginEN.html" class="text-gray-700 hover:underline">Log In</a>
    </nav>
  </header>

  <main class="max-w-4xl mx-auto mt-10 p-6">
    <h1 class="text-3xl font-bold text-green-900 mb-8">Mi Carrito de Compras</h1>

    <%
      // Obtenemos el carrito de la sesión
      List<Producto> carrito = (List<Producto>) session.getAttribute("carrito");

      // Variable para calcular el total
      double totalCarrito = 0;

      // Formateador para moneda
      NumberFormat formatter = NumberFormat.getCurrencyInstance(); // Formato $0.00
    %>

    <div class="bg-white shadow-md rounded-lg p-6">
      <%
        // Verificamos si el carrito está vacío o no existe
        if (carrito == null || carrito.isEmpty()) {
      %>
          <p class="text-gray-700 text-center">Tu carrito está vacío.</p>

          <a href="CatalogoController" class="mt-6 w-full text-center bg-gray-600 text-white py-2 rounded hover:bg-gray-700 block">
              Ver Catálogo
          </a>
      <%
        } else {
          // Si hay productos, los recorremos
      %>
          <div class="divide-y divide-gray-200">
            <%
              for (Producto p : carrito) {
                // Sumamos al total
                totalCarrito += p.getPrice();
            %>
                <div class="flex items-center justify-between py-4">
                  <div class="flex items-center space-x-4">
                    <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>" class="h-16 w-16 object-cover rounded">
                    <div>
                      <h3 class="font-semibold text-lg"><%= p.getName() %></h3>
                      <p class="text-sm text-gray-500"><%= p.getBrand() %></p>
                    </div>
                  </div>
                  <span class="font-semibold text-gray-900"><%= formatter.format(p.getPrice()) %></span>
                </div>
            <%
              } // Fin del bucle for
            %>
          </div>

          <div class="mt-6 pt-4 border-t border-gray-200">
            <div class="flex justify-between items-center">
              <span class="text-lg font-semibold text-gray-900">Total a Pagar:</span>
              <span class="text-xl font-bold text-green-900">
                <%= formatter.format(totalCarrito) %>
              </span>
            </div>

            <a href="CatalogoController" class="mt-6 w-full text-center bg-gray-600 text-white py-2 rounded hover:bg-gray-700 block">
              Seguir Comprando
            </a>

            <a href="#" class="mt-2 w-full text-center bg-green-800 text-white py-2 rounded hover:bg-green-900 block">
              Proceder al Pago (Checkout)
            </a>
          </div>
      <%
        } // Fin del 'else'
      %>
    </div>
  </main>

  <footer class="bg-green-900 text-white text-sm mt-12 p-6">
     <div class="text-center mt-6">© 2024 Encanto Natural. All rights reserved.</div>
  </footer>
</body>
</html>