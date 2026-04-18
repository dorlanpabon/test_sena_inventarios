package com.inventario.controller;

import com.inventario.model.User;
import com.inventario.service.SaleService;
import com.inventario.util.SessionUtil;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "salesConfirmServlet", urlPatterns = "/ventas/confirmar")
public class SalesConfirmServlet extends BaseServlet {
    private final SaleService saleService = new SaleService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            User user = SessionUtil.getLoggedUser(request);
            saleService.checkout(user, request.getSession());
            setFlash(request, "Venta registrada correctamente");
            redirect(request, response, "/mis-compras");
        } catch (IllegalArgumentException | IllegalStateException e) {
            setFlash(request, e.getMessage());
            redirect(request, response, "/carrito");
        }
    }
}
