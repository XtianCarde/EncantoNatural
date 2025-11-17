package com.encantonatural.controlador;

import com.encantonatural.modelo.Producto;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/CarritoController")
public class CarritoController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. OBTENER LA SESIÓN
        HttpSession session = request.getSession(true);

        // 2. OBTENER (O CREAR) LA LISTA DEL CARRITO
        List<Producto> carrito = (List<Producto>) session.getAttribute("carrito");
        if (carrito == null) {
            carrito = new ArrayList<>();
        }

        // 3. OBTENER EL PRODUCTO A AÑADIR
        int idProducto = Integer.parseInt(request.getParameter("idProducto"));
        Producto productoAAgregar = Producto.findById(idProducto);

        if (productoAAgregar != null) {
            // 4. AÑADIR EL PRODUCTO A LA LISTA
            carrito.add(productoAAgregar);
        }

        // 5. GUARDAR LA LISTA ACTUALIZADA EN LA SESIÓN
        session.setAttribute("carrito", carrito);

        // 6. ¡CAMBIO CLAVE! REDIRIGIR DE VUELTA AL CATÁLOGO
        // Añadimos un parámetro URL (?carrito=abierto)
        // para que el JavaScript sepa que debe abrir el sidebar.
        response.sendRedirect("CatalogoController?carrito=abierto");
    }
}