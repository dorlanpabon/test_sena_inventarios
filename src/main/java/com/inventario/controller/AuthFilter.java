package com.inventario.controller;

import com.inventario.model.RoleType;
import com.inventario.util.SessionUtil;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebFilter(filterName = "authFilter", urlPatterns = {
        "/logout",
        "/carrito",
        "/carrito/*",
        "/ventas",
        "/ventas/*",
        "/mis-compras",
        "/productos/nuevo",
        "/productos/editar",
        "/productos/eliminar"
})
public class AuthFilter implements Filter {
    @Override
    public void doFilter(jakarta.servlet.ServletRequest servletRequest,
                         jakarta.servlet.ServletResponse servletResponse,
                         FilterChain filterChain) throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) servletRequest;
        HttpServletResponse response = (HttpServletResponse) servletResponse;

        if (SessionUtil.getLoggedUser(request) == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String path = request.getServletPath();
        if (path.startsWith("/carrito") || path.equals("/mis-compras") || path.equals("/ventas/confirmar")) {
            if (!SessionUtil.hasRole(request, RoleType.CLIENTE)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Solo los clientes pueden comprar");
                return;
            }
        }

        filterChain.doFilter(servletRequest, servletResponse);
    }
}
