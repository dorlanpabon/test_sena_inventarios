package com.inventario.service;

import com.inventario.dao.UserDao;
import com.inventario.model.RoleType;
import com.inventario.model.User;
import com.inventario.util.PasswordUtil;

import java.util.Optional;

public class AuthService {
    private final UserDao userDao = new UserDao();

    public User register(String nombre, String correo, String password) {
        if (nombre == null || nombre.isBlank()) {
            throw new IllegalArgumentException("El nombre es obligatorio");
        }
        if (correo == null || correo.isBlank()) {
            throw new IllegalArgumentException("El correo es obligatorio");
        }
        if (password == null || password.isBlank()) {
            throw new IllegalArgumentException("La contrasena es obligatoria");
        }
        if (userDao.findByEmail(correo.trim().toLowerCase()).isPresent()) {
            throw new IllegalArgumentException("El correo ya esta registrado");
        }

        User user = new User();
        user.setNombre(nombre.trim());
        user.setCorreo(correo.trim().toLowerCase());
        user.setPasswordHash(PasswordUtil.hash(password));
        user.setRole(userDao.findRoleByName(RoleType.CLIENTE));
        user.setActivo(true);
        userDao.create(user);
        return user;
    }

    public User login(String correo, String password) {
        if (correo == null || correo.isBlank() || password == null || password.isBlank()) {
            throw new IllegalArgumentException("Debes ingresar correo y contrasena");
        }
        Optional<User> optionalUser = userDao.findByEmail(correo.trim().toLowerCase());
        User user = optionalUser.orElseThrow(() -> new IllegalArgumentException("Credenciales invalidas"));
        if (!user.isActivo()) {
            throw new IllegalArgumentException("El usuario esta inactivo");
        }
        if (!PasswordUtil.matches(password, user.getPasswordHash())) {
            throw new IllegalArgumentException("Credenciales invalidas");
        }
        return user;
    }
}
