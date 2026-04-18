package com.inventario.controller;

import com.inventario.dao.CategoryDao;
import com.inventario.dao.ProductDao;
import com.inventario.model.Category;
import com.inventario.model.Product;
import com.inventario.model.RoleType;
import com.inventario.util.ViewUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;

@WebServlet(name = "productNewServlet", urlPatterns = "/productos/nuevo")
public class ProductNewServlet extends BaseServlet {
    private final ProductDao productDao = new ProductDao();
    private final CategoryDao categoryDao = new CategoryDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!hasRole(request, RoleType.ADMIN)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "No autorizado");
            return;
        }
        request.setAttribute("categories", categoryDao.findAll());
        request.setAttribute("product", new Product());
        request.setAttribute("formAction", request.getContextPath() + "/productos/nuevo");
        ViewUtil.render(request, response, "products/form");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        if (!hasRole(request, RoleType.ADMIN)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "No autorizado");
            return;
        }
        try {
            Product product = buildProduct(request);
            productDao.create(product);
            setFlash(request, "Producto creado correctamente");
            redirect(request, response, "/productos");
        } catch (IllegalArgumentException e) {
            request.setAttribute("error", e.getMessage());
            request.setAttribute("categories", categoryDao.findAll());
            request.setAttribute("product", buildDraftProduct(request));
            request.setAttribute("formAction", request.getContextPath() + "/productos/nuevo");
            ViewUtil.render(request, response, "products/form");
        }
    }

    private Product buildProduct(HttpServletRequest request) {
        Product product = buildDraftProduct(request);
        Category category = categoryDao.findById(Integer.parseInt(request.getParameter("categoriaId")))
                .orElseThrow(() -> new IllegalArgumentException("La categoria es obligatoria"));
        product.setCategoria(category);
        validateProduct(product);
        return product;
    }

    private Product buildDraftProduct(HttpServletRequest request) {
        try {
            Product product = new Product();
            String nombre = request.getParameter("nombre");
            String descripcion = request.getParameter("descripcion");
            if (nombre == null || nombre.isBlank()) {
                throw new IllegalArgumentException("El nombre del producto es obligatorio");
            }
            product.setNombre(nombre.trim());
            product.setDescripcion(descripcion == null ? "" : descripcion.trim());
            product.setPrecio(new BigDecimal(request.getParameter("precio")));
            product.setStock(Integer.parseInt(request.getParameter("stock")));
            product.setActivo("on".equals(request.getParameter("activo")) || "true".equals(request.getParameter("activo")));
            return product;
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("Precio y stock deben ser numericos");
        }
    }

    private void validateProduct(Product product) {
        if (product.getPrecio() == null || product.getPrecio().compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("El precio debe ser mayor que cero");
        }
        if (product.getStock() < 0) {
            throw new IllegalArgumentException("El stock no puede ser negativo");
        }
    }
}
