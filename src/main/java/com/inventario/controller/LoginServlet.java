package com.inventario.controller;

import com.inventario.model.User;
import com.inventario.service.AuthService;
import com.inventario.util.SessionUtil;
import com.inventario.util.ViewUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "loginServlet", urlPatterns = "/login")
public class LoginServlet extends BaseServlet {
    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("flash", consumeFlash(request));
        ViewUtil.render(request, response, "auth/login");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        try {
            User user = authService.login(request.getParameter("correo"), request.getParameter("password"));
            request.getSession().setAttribute(SessionUtil.AUTH_USER, user);
            setFlash(request, "Bienvenido, " + user.getNombre());
            redirect(request, response, "/productos");
        } catch (IllegalArgumentException e) {
            request.setAttribute("error", e.getMessage());
            request.setAttribute("correo", request.getParameter("correo"));
            ViewUtil.render(request, response, "auth/login");
        }
    }
}
