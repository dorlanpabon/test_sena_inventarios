package com.inventario.controller;

import com.inventario.dao.ProductDao;
import com.inventario.model.RoleType;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "productDeleteServlet", urlPatterns = "/productos/eliminar")
public class ProductDeleteServlet extends BaseServlet {
    private final ProductDao productDao = new ProductDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        if (!hasRole(request, RoleType.ADMIN)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "No autorizado");
            return;
        }
        int productId = Integer.parseInt(request.getParameter("id"));
        productDao.deactivate(productId);
        setFlash(request, "Producto desactivado correctamente");
        redirect(request, response, "/productos");
    }
}
