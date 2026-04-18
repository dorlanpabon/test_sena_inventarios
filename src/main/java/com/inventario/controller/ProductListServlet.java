package com.inventario.controller;

import com.inventario.dao.CategoryDao;
import com.inventario.dao.ProductDao;
import com.inventario.model.RoleType;
import com.inventario.util.SessionUtil;
import com.inventario.util.ViewUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "productListServlet", urlPatterns = "/productos")
public class ProductListServlet extends BaseServlet {
    private final ProductDao productDao = new ProductDao();
    private final CategoryDao categoryDao = new CategoryDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        boolean adminView = SessionUtil.hasRole(request, RoleType.ADMIN);
        String q = request.getParameter("q");
        Integer categoryId = parseCategoryId(request.getParameter("categoriaId"));
        boolean hasFilters = (q != null && !q.isBlank()) || categoryId != null;

        request.setAttribute("products", hasFilters
                ? productDao.search(q, categoryId, !adminView)
                : (adminView ? productDao.findAll() : productDao.findActiveCatalog()));
        request.setAttribute("categories", categoryDao.findAll());
        request.setAttribute("searchTerm", q == null ? "" : q.trim());
        request.setAttribute("selectedCategoryId", categoryId);
        request.setAttribute("flash", consumeFlash(request));
        ViewUtil.render(request, response, "products/list");
    }

    private Integer parseCategoryId(String value) {
        if (value == null || value.isBlank()) {
            return null;
        }
        try {
            int categoryId = Integer.parseInt(value);
            return categoryId > 0 ? categoryId : null;
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
