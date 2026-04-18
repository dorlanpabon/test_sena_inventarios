package com.inventario.controller;

import com.inventario.service.CartService;
import com.inventario.util.ViewUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "cartServlet", urlPatterns = "/carrito")
public class CartServlet extends BaseServlet {
    private final CartService cartService = new CartService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("items", cartService.getItems(request.getSession()));
        request.setAttribute("total", cartService.getTotal(request.getSession()));
        request.setAttribute("flash", consumeFlash(request));
        ViewUtil.render(request, response, "cart/view");
    }
}
