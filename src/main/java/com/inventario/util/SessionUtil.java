package com.inventario.util;

import com.inventario.model.RoleType;
import com.inventario.model.User;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

public final class SessionUtil {
    public static final String AUTH_USER = "authUser";
    public static final String CART = "cart";

    private SessionUtil() {
    }

    public static User getLoggedUser(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session == null ? null : (User) session.getAttribute(AUTH_USER);
    }

    public static boolean hasRole(HttpServletRequest request, RoleType... roles) {
        User user = getLoggedUser(request);
        if (user == null || user.getRole() == null) {
            return false;
        }
        for (RoleType role : roles) {
            if (user.getRole().getNombre() == role) {
                return true;
            }
        }
        return false;
    }
}
