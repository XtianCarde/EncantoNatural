package com.encantonatural.controlador;

import com.encantonatural.modelo.Usuario;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession; // ¡Importante para el login!

import java.io.IOException;

@WebServlet("/LoginController")
public class LoginController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Recibimos los datos del formulario LoginEN.html
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // 2. Lógica de Negocio (SIMULACIÓN - Aún no hay BD)
        // En un proyecto real, aquí buscaríamos en la Base de Datos.

        if ("cliente@encanto.com".equals(email) && "12345".equals(password)) {
            // --- Caso Éxito ---

            // 3. Creamos un objeto Usuario (simulado)
            // Reutilizamos el POJO Usuario.java que ya teníamos
            Usuario usuarioLogueado = new Usuario("Usuario Ejemplo", "cliente", email, password, "555-1234", "Calle Falsa 123");

            // 4. MANEJO DE SESIÓN (¡Nuevo!)
            // Obtenemos la sesión (el "bolsillo") del usuario. Si no existe, la crea.
            HttpSession session = request.getSession();

            // Guardamos el objeto Usuario en la sesión.
            // Ahora este usuario existirá mientras el navegador esté abierto.
            session.setAttribute("usuarioLogueado", usuarioLogueado);

            // 5. Redirigimos a la página de bienvenida
            RequestDispatcher dispatcher = request.getRequestDispatcher("bienvenido.jsp");
            dispatcher.forward(request, response);

        } else {
            // --- Caso Fallido ---

            // 5. Redirigimos a una página de error
            RequestDispatcher dispatcher = request.getRequestDispatcher("loginError.jsp");
            dispatcher.forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Si alguien intenta acceder por GET, lo mandamos al formulario
        response.sendRedirect("LoginEN.html");
    }
}