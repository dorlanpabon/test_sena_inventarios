package com.inventario.dao;

import com.inventario.model.Category;
import com.inventario.util.ConnectionManager;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class CategoryDao {
    public List<Category> findAll() {
        String sql = "SELECT id, nombre FROM categorias ORDER BY nombre";
        List<Category> categories = new ArrayList<>();
        try (Connection connection = ConnectionManager.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                categories.add(new Category(resultSet.getInt("id"), resultSet.getString("nombre")));
            }
            return categories;
        } catch (SQLException e) {
            throw new IllegalStateException("No fue posible listar categorias", e);
        }
    }

    public Optional<Category> findById(int id) {
        String sql = "SELECT id, nombre FROM categorias WHERE id = ?";
        try (Connection connection = ConnectionManager.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);
            ResultSet resultSet = statement.executeQuery();
            if (resultSet.next()) {
                return Optional.of(new Category(resultSet.getInt("id"), resultSet.getString("nombre")));
            }
            return Optional.empty();
        } catch (SQLException e) {
            throw new IllegalStateException("No fue posible consultar la categoria", e);
        }
    }
}
