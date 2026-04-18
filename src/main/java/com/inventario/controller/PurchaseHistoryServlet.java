package com.inventario.controller;

import com.inventario.service.SaleService;
import com.inventario.util.SessionUtil;
import com.inventario.util.ViewUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "purchaseHistoryServlet", urlPatterns = "/mis-compras")
public class PurchaseHistoryServlet extends BaseServlet {
    private final SaleService saleService = new SaleService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("sales", saleService.listByClient(SessionUtil.getLoggedUser(request).getId()));
        request.setAttribute("flash", consumeFlash(request));
        ViewUtil.render(request, response, "sales/history");
    }
}
