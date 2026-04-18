package com.inventario.controller;

import com.inventario.service.CartService;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "cartAddServlet", urlPatterns = "/carrito/agregar")
public class CartAddServlet extends BaseServlet {
    private final CartService cartService = new CartService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            cartService.addProduct(
                    request.getSession(),
                    Integer.parseInt(request.getParameter("productoId")),
                    Integer.parseInt(request.getParameter("cantidad"))
            );
            setFlash(request, "Producto agregado al carrito");
        } catch (IllegalArgumentException e) {
            setFlash(request, e.getMessage());
        }
        redirect(request, response, "/productos");
    }
}
