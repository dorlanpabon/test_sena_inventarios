package com.inventario.dao;

import com.inventario.model.Role;
import com.inventario.model.RoleType;
import com.inventario.model.User;
import com.inventario.util.ConnectionManager;

import java.sql.*;
import java.util.Optional;

public class UserDao {
    private static final String BASE_SELECT = """
            SELECT u.id, u.nombre, u.correo, u.password_hash, u.activo, u.fecha_creacion,
                   r.id AS rol_id, r.nombre AS rol_nombre
            FROM usuarios u
            INNER JOIN roles r ON r.id = u.rol_id
            """;

    public Optional<User> findByEmail(String email) {
        String sql = BASE_SELECT + " WHERE u.correo = ?";
        try (Connection connection = ConnectionManager.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, email);
            ResultSet resultSet = statement.executeQuery();
            if (resultSet.next()) {
                return Optional.of(map(resultSet));
            }
            return Optional.empty();
        } catch (SQLException e) {
            throw new IllegalStateException("No fue posible consultar el usuario por correo", e);
        }
    }

    public void create(User user) {
        String sql = "INSERT INTO usuarios (nombre, correo, password_hash, rol_id, activo) VALUES (?, ?, ?, ?, ?)";
        try (Connection connection = ConnectionManager.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            statement.setString(1, user.getNombre());
            statement.setString(2, user.getCorreo());
            statement.setString(3, user.getPasswordHash());
            statement.setInt(4, user.getRole().getId());
            statement.setBoolean(5, user.isActivo());
            statement.executeUpdate();
            ResultSet keys = statement.getGeneratedKeys();
            if (keys.next()) {
                user.setId(keys.getInt(1));
            }
        } catch (SQLException e) {
            throw new IllegalStateException("No fue posible crear el usuario", e);
        }
    }

    public Role findRoleByName(RoleType roleType) {
        String sql = "SELECT id, nombre FROM roles WHERE nombre = ?";
        try (Connection connection = ConnectionManager.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, roleType.name());
            ResultSet resultSet = statement.executeQuery();
            if (!resultSet.next()) {
                throw new IllegalStateException("Rol no encontrado: " + roleType);
            }
            return new Role(resultSet.getInt("id"), RoleType.valueOf(resultSet.getString("nombre")));
        } catch (SQLException e) {
            throw new IllegalStateException("No fue posible consultar el rol", e);
        }
    }

    private User map(ResultSet resultSet) throws SQLException {
        Role role = new Role(resultSet.getInt("rol_id"), RoleType.valueOf(resultSet.getString("rol_nombre")));
        User user = new User();
        user.setId(resultSet.getInt("id"));
        user.setNombre(resultSet.getString("nombre"));
        user.setCorreo(resultSet.getString("correo"));
        user.setPasswordHash(resultSet.getString("password_hash"));
        user.setRole(role);
        user.setActivo(resultSet.getBoolean("activo"));
        Timestamp fechaCreacion = resultSet.getTimestamp("fecha_creacion");
        if (fechaCreacion != null) {
            user.setFechaCreacion(fechaCreacion.toLocalDateTime());
        }
        return user;
    }
}
