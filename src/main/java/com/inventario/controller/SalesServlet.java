package com.inventario.controller;

import com.inventario.model.RoleType;
import com.inventario.service.SaleService;
import com.inventario.util.ViewUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "salesServlet", urlPatterns = "/ventas")
public class SalesServlet extends BaseServlet {
    private final SaleService saleService = new SaleService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!hasRole(request, RoleType.ADMIN, RoleType.VENDEDOR)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "No autorizado");
            return;
        }
        request.setAttribute("sales", saleService.listAll());
        request.setAttribute("flash", consumeFlash(request));
        ViewUtil.render(request, response, "sales/list");
    }
}
