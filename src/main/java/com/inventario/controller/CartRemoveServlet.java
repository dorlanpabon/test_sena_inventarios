package com.inventario.controller;

import com.inventario.service.CartService;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "cartRemoveServlet", urlPatterns = "/carrito/eliminar")
public class CartRemoveServlet extends BaseServlet {
    private final CartService cartService = new CartService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        cartService.removeProduct(request.getSession(), Integer.parseInt(request.getParameter("productoId")));
        setFlash(request, "Producto retirado del carrito");
        redirect(request, response, "/carrito");
    }
}
