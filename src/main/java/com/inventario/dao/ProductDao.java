package com.inventario.dao;

import com.inventario.model.Category;
import com.inventario.model.Product;
import com.inventario.util.ConnectionManager;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class ProductDao {
    private static final String BASE_SELECT = """
            SELECT p.id, p.nombre, p.descripcion, p.precio, p.stock, p.activo, p.fecha_creacion,
                   c.id AS categoria_id, c.nombre AS categoria_nombre
            FROM productos p
            INNER JOIN categorias c ON c.id = p.categoria_id
            """;

    public List<Product> findAll() {
        return query(BASE_SELECT + " ORDER BY p.fecha_creacion DESC");
    }

    public List<Product> findActiveCatalog() {
        return query(BASE_SELECT + " WHERE p.activo = TRUE AND p.stock > 0 ORDER BY p.nombre");
    }

    public List<Product> search(String term, Integer categoryId, boolean onlyActiveCatalog) {
        StringBuilder sql = new StringBuilder(BASE_SELECT);
        List<Object> params = new ArrayList<>();
        List<String> conditions = new ArrayList<>();

        if (onlyActiveCatalog) {
            conditions.add("p.activo = TRUE");
            conditions.add("p.stock > 0");
        }
        if (term != null && !term.isBlank()) {
            conditions.add("(LOWER(p.nombre) LIKE ? OR LOWER(p.descripcion) LIKE ?)");
            String like = "%" + term.trim().toLowerCase() + "%";
            params.add(like);
            params.add(like);
        }
        if (categoryId != null && categoryId > 0) {
            conditions.add("p.categoria_id = ?");
            params.add(categoryId);
        }
        if (!conditions.isEmpty()) {
            sql.append(" WHERE ").append(String.join(" AND ", conditions));
        }
        sql.append(onlyActiveCatalog ? " ORDER BY p.nombre" : " ORDER BY p.fecha_creacion DESC");
        return query(sql.toString(), params.toArray());
    }

    public Optional<Product> findById(int id) {
        List<Product> products = query(BASE_SELECT + " WHERE p.id = ?", id);
        return products.isEmpty() ? Optional.empty() : Optional.of(products.get(0));
    }

    public void create(Product product) {
        String sql = "INSERT INTO productos (nombre, descripcion, precio, stock, categoria_id, activo) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection connection = ConnectionManager.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            fillMutationStatement(statement, product);
            statement.executeUpdate();
            ResultSet keys = statement.getGeneratedKeys();
            if (keys.next()) {
                product.setId(keys.getInt(1));
            }
        } catch (SQLException e) {
            throw new IllegalStateException("No fue posible crear el producto", e);
        }
    }

    public void update(Product product) {
        String sql = "UPDATE productos SET nombre = ?, descripcion = ?, precio = ?, stock = ?, categoria_id = ?, activo = ? WHERE id = ?";
        try (Connection connection = ConnectionManager.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            fillMutationStatement(statement, product);
            statement.setInt(7, product.getId());
            statement.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("No fue posible actualizar el producto", e);
        }
    }

    public void deactivate(int id) {
        String sql = "UPDATE productos SET activo = FALSE WHERE id = ?";
        try (Connection connection = ConnectionManager.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);
            statement.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("No fue posible desactivar el producto", e);
        }
    }

    private void fillMutationStatement(PreparedStatement statement, Product product) throws SQLException {
        statement.setString(1, product.getNombre());
        statement.setString(2, product.getDescripcion());
        statement.setBigDecimal(3, product.getPrecio());
        statement.setInt(4, product.getStock());
        statement.setInt(5, product.getCategoria().getId());
        statement.setBoolean(6, product.isActivo());
    }

    private List<Product> query(String sql, Object... params) {
        List<Product> products = new ArrayList<>();
        try (Connection connection = ConnectionManager.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            for (int i = 0; i < params.length; i++) {
                statement.setObject(i + 1, params[i]);
            }
            ResultSet resultSet = statement.executeQuery();
            while (resultSet.next()) {
                products.add(map(resultSet));
            }
            return products;
        } catch (SQLException e) {
            throw new IllegalStateException("No fue posible consultar productos", e);
        }
    }

    private Product map(ResultSet resultSet) throws SQLException {
        Product product = new Product();
        product.setId(resultSet.getInt("id"));
        product.setNombre(resultSet.getString("nombre"));
        product.setDescripcion(resultSet.getString("descripcion"));
        product.setPrecio(resultSet.getBigDecimal("precio"));
        product.setStock(resultSet.getInt("stock"));
        product.setActivo(resultSet.getBoolean("activo"));
        Timestamp timestamp = resultSet.getTimestamp("fecha_creacion");
        if (timestamp != null) {
            product.setFechaCreacion(timestamp.toLocalDateTime());
        }
        product.setCategoria(new Category(resultSet.getInt("categoria_id"), resultSet.getString("categoria_nombre")));
        return product;
    }
}
