package com.inventario.controller;

import com.inventario.service.CartService;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "cartUpdateServlet", urlPatterns = "/carrito/actualizar")
public class CartUpdateServlet extends BaseServlet {
    private final CartService cartService = new CartService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            cartService.updateProduct(
                    request.getSession(),
                    Integer.parseInt(request.getParameter("productoId")),
                    Integer.parseInt(request.getParameter("cantidad"))
            );
            setFlash(request, "Carrito actualizado");
        } catch (IllegalArgumentException e) {
            setFlash(request, e.getMessage());
        }
        redirect(request, response, "/carrito");
    }
}
