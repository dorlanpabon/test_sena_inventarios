package com.inventario.controller;

import com.inventario.model.RoleType;
import com.inventario.util.SessionUtil;
import com.inventario.util.ViewUtil;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public abstract class BaseServlet extends HttpServlet {
    protected void redirect(HttpServletRequest request, HttpServletResponse response, String path) throws IOException {
        ViewUtil.redirect(request, response, path);
    }

    protected void setFlash(HttpServletRequest request, String message) {
        request.getSession().setAttribute("flash", message);
    }

    protected String consumeFlash(HttpServletRequest request) {
        Object flash = request.getSession().getAttribute("flash");
        if (flash != null) {
            request.getSession().removeAttribute("flash");
            return flash.toString();
        }
        return null;
    }

    protected boolean hasRole(HttpServletRequest request, RoleType... roles) {
        return SessionUtil.hasRole(request, roles);
    }
}
