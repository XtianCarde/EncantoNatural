package com.encantonatural.controlador;

import com.encantonatural.modelo.Producto;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession; // Importado

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/CatalogoController")
public class CatalogoController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. OBTENER LISTA DE PRODUCTOS (Simulación BD)
        List<Producto> listaProductos = new ArrayList<>();
        listaProductos.add(new Producto(1, "Facial Cleanser", 16.00, "Limpiador facial profundo.", "imgs/LimpiadorFacial.webp", "Neutrogena"));
        listaProductos.add(new Producto(2, "Hydration Cream", 24.00, "Crema hidratante en gel.", "imgs/GelHidratante.webp", "Nivea"));
        listaProductos.add(new Producto(3, "Vitamin C Serum", 25.00, "Serum anti-manchas.", "imgs/VitaminaC.webp", "Garnier"));

        // Pasamos la lista de productos al request
        request.setAttribute("catalogo", listaProductos);

        // --- ¡NUEVO! OBTENER CARRITO DE LA SESIÓN ---
        HttpSession session = request.getSession();
        List<Producto> carrito = (List<Producto>) session.getAttribute("carrito");

        // Si no hay carrito (primera visita), creamos uno vacío
        if (carrito == null) {
            carrito = new ArrayList<>();
        }

        // Pasamos AMBAS listas a la vista
        request.setAttribute("carritoActual", carrito);

        // 3. REDIRECCIONAR A LA VISTA (JSP)
        RequestDispatcher dispatcher = request.getRequestDispatcher("catalogo.jsp");
        dispatcher.forward(request, response);
    }
}