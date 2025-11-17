<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.encantonatural.modelo.Producto" %>
<%@ page import="java.text.NumberFormat" %>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Catálogo - Encanto Natural</title>
  <script src="https://cdn.tailwindcss.com"></script>

  <style>
    body {
        display: flex;
        flex-direction: column;
        min-height: 100vh;
    }
    main {
        flex-grow: 1;
    }

    /* El fondo oscuro */
    #cart-overlay {
      position: fixed; top: 0; left: 0;
      width: 100%; height: 100%;
      background: rgba(0, 0, 0, 0.5);
      z-index: 9;
      display: none; /* Oculto por defecto */
    }

    /* La pestaña lateral del carrito */
    #cart-sidebar {
      position: fixed; top: 0; right: -400px; /* Oculto fuera de la pantalla */
      width: 400px; height: 100%;
      background: white;
      z-index: 10;
      transition: right 0.3s ease-in-out;
      display: flex; flex-direction: column;
    }
  </style>
</head>
<body class="bg-white font-sans">

  <header class="flex justify-between items-center p-4 border-b">
    <div class="flex items-center gap-2">
      <img src="imgs/logo-hoja.png" alt="Logo" class="h-10 w-10 object-contain" />
      <span class="text-green-900 font-bold text-xl">Encanto Natural</span>
    </div>
    <nav class="space-x-4 text-sm">
      <button id="open-cart-button" class="text-gray-700 hover:underline">
        Ver Carrito
      </button>
    </nav>
  </header>

  <main class="max-w-6xl mx-auto mt-16 p-6">
    <h2 class="text-3xl font-bold text-green-900 mb-8">Nuestros Productos</h2>

    <%-- Obtenemos la lista de productos del controlador --%>
    <%
      List<Producto> productos = (List<Producto>) request.getAttribute("catalogo");
    %>

    <div class="grid gap-6 sm:grid-cols-2 md:grid-cols-3">

      <%-- Bucle 'for' para dibujar cada producto --%>
      <% for (Producto prod : productos) { %>

        <div class="border p-4 rounded shadow hover:shadow-lg transition">

          <img src="<%= prod.getImageUrl() %>" alt="<%= prod.getName() %>" class="mb-4 mx-auto h-48 object-cover">
          <h3 class="font-semibold text-lg"><%= prod.getName() %></h3>
          <p class="text-sm text-gray-600">$<%= String.format("%.2f", prod.getPrice()) %></p>

          <form action="CarritoController" method="POST">
              <input type="hidden" name="idProducto" value="<%= prod.getId() %>" />
              <button type="submit" class="mt-2 w-full bg-green-800 text-white px-4 py-1 rounded hover:bg-green-900">
                  Agregar al Carrito
              </button>
          </form>
        </div>

      <% } // Fin del bucle 'for' %>

    </div>
  </main>

  <footer class="bg-green-900 text-white text-sm mt-12 p-6">
    <div class="text-center">© 2024 Encanto Natural. All rights reserved.</div>
  </footer>

  <div id="cart-overlay"></div>

  <aside id="cart-sidebar" class="p-6">

    <div class="flex justify-between items-center border-b pb-4">
      <h2 class="text-2xl font-bold text-green-900">Mi Carrito</h2>
      <button id="close-cart" class="text-gray-600 text-3xl">&times;</button>
    </div>

    <div class="flex-grow overflow-y-auto mt-4">
      <%
        // Obtenemos el carrito que nos pasó el CatalogoController
        List<Producto> carrito = (List<Producto>) request.getAttribute("carritoActual");
        double totalCarrito = 0;
        NumberFormat formatter = NumberFormat.getCurrencyInstance();
      %>

      <% if (carrito == null || carrito.isEmpty()) { %>
          <p class="text-gray-700 text-center mt-10">Tu carrito está vacío.</p>
      <% } else { %>
          <div class="divide-y divide-gray-200">
          <% for (Producto p : carrito) {
               totalCarrito += p.getPrice();
          %>
              <div class="flex items-center py-4">
                <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>" class="h-16 w-16 object-cover rounded">
                <div class="ml-4">
                  <h3 class="font-semibold text-md"><%= p.getName() %></h3>
                  <span class="font-medium text-gray-900"><%= formatter.format(p.getPrice()) %></span>
                </div>
              </div>
          <% } // Fin del bucle 'for' del carrito %>
          </div>
      <% } // Fin del 'else' del carrito %>
    </div>

    <% if (carrito != null && !carrito.isEmpty()) { %>
        <div class="border-t pt-4">
          <div class="flex justify-between items-center">
            <span class="text-lg font-semibold text-gray-900">Total:</span>
            <span class="text-xl font-bold text-green-900">
              <%= formatter.format(totalCarrito) %>
            </span>
          </div>
          <a href="#" class="mt-4 w-full text-center bg-green-800 text-white py-2 rounded hover:bg-green-900 block">
            Proceder al Pago
          </a>
        </div>
    <% } %>
  </aside>

  <script>
    // Obtenemos los elementos
    const cartButton = document.getElementById('open-cart-button');
    const closeButton = document.getElementById('close-cart');
    const overlay = document.getElementById('cart-overlay');
    const sidebar = document.getElementById('cart-sidebar');

    // Función para abrir
    function openCart() {
      sidebar.style.right = '0';
      overlay.style.display = 'block';
    }

    // Función para cerrar
    function closeCart() {
      sidebar.style.right = '-400px';
      overlay.style.display = 'none';
    }

    // Asignamos los eventos
    cartButton.addEventListener('click', openCart);
    closeButton.addEventListener('click', closeCart);
    overlay.addEventListener('click', closeCart);

    // VERIFICACIÓN: ¿Nos redirigió el CarritoController?
    // Esto lee la URL (ej: ...?carrito=abierto)
    const params = new URLSearchParams(window.location.search);
    if (params.get('carrito') === 'abierto') {
      openCart(); // Si es así, abrimos el carrito automáticamente
    }
  </script>

</body>
</html>