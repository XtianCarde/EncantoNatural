package com.encantonatural.controlador;

import com.encantonatural.modelo.Usuario;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/UsuarioController")
public class UsuarioController extends HttpServlet {

    /**
     * MÉTODO doPost:
     * @param request  (Petición): El objeto que trae TODOS los datos del formulario.
     * @param response (Respuesta): El objeto que usaremos para enviar la respuesta al usuario.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        Usuario nuevoUsuario = new Usuario(name, username, email, password, phone, address);

        request.setAttribute("usuarioRegistrado", nuevoUsuario);

        RequestDispatcher dispatcher = request.getRequestDispatcher("registroExitoso.jsp");
        dispatcher.forward(request, response);
    }

    /**
     * MÉTODO doGet:
     * Este método maneja peticiones GET.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        RequestDispatcher dispatcher = request.getRequestDispatcher("index.html");
        dispatcher.forward(request, response);
    }
}

