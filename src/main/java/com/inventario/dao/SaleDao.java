package com.inventario.dao;

import com.inventario.model.Product;
import com.inventario.model.Sale;
import com.inventario.model.SaleDetail;
import com.inventario.model.User;
import com.inventario.util.ConnectionManager;

import java.sql.*;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class SaleDao {
    public void createSale(Sale sale) {
        String saleSql = "INSERT INTO ventas (cliente_id, vendedor_id, total) VALUES (?, ?, ?)";
        String stockSql = "UPDATE productos SET stock = stock - ? WHERE id = ? AND stock >= ?";
        String detailSql = "INSERT INTO detalle_ventas (venta_id, producto_id, cantidad, precio_unitario, subtotal) VALUES (?, ?, ?, ?, ?)";

        try (Connection connection = ConnectionManager.getConnection()) {
            connection.setAutoCommit(false);
            try {
                try (PreparedStatement saleStatement = connection.prepareStatement(saleSql, Statement.RETURN_GENERATED_KEYS)) {
                    saleStatement.setInt(1, sale.getCliente().getId());
                    if (sale.getVendedor() == null) {
                        saleStatement.setNull(2, Types.INTEGER);
                    } else {
                        saleStatement.setInt(2, sale.getVendedor().getId());
                    }
                    saleStatement.setBigDecimal(3, sale.getTotal());
                    saleStatement.executeUpdate();
                    ResultSet saleKeys = saleStatement.getGeneratedKeys();
                    if (saleKeys.next()) {
                        sale.setId(saleKeys.getInt(1));
                    }
                }

                try (PreparedStatement stockStatement = connection.prepareStatement(stockSql);
                     PreparedStatement detailStatement = connection.prepareStatement(detailSql)) {
                    for (SaleDetail detail : sale.getDetalles()) {
                        stockStatement.setInt(1, detail.getCantidad());
                        stockStatement.setInt(2, detail.getProducto().getId());
                        stockStatement.setInt(3, detail.getCantidad());
                        if (stockStatement.executeUpdate() == 0) {
                            throw new IllegalStateException("Stock insuficiente para " + detail.getProducto().getNombre());
                        }

                        detailStatement.setInt(1, sale.getId());
                        detailStatement.setInt(2, detail.getProducto().getId());
                        detailStatement.setInt(3, detail.getCantidad());
                        detailStatement.setBigDecimal(4, detail.getPrecioUnitario());
                        detailStatement.setBigDecimal(5, detail.getSubtotal());
                        detailStatement.addBatch();
                    }
                    detailStatement.executeBatch();
                }
                connection.commit();
            } catch (Exception e) {
                connection.rollback();
                throw e;
            }
        } catch (Exception e) {
            throw new IllegalStateException("No fue posible registrar la venta", e);
        }
    }

    public List<Sale> findAllSales() {
        return querySales("""
                SELECT v.id AS venta_id, v.total, v.fecha_venta,
                       c.id AS cliente_id, c.nombre AS cliente_nombre,
                       ve.id AS vendedor_id, ve.nombre AS vendedor_nombre,
                       d.id AS detalle_id, d.cantidad, d.precio_unitario, d.subtotal,
                       p.id AS producto_id, p.nombre AS producto_nombre
                FROM ventas v
                INNER JOIN usuarios c ON c.id = v.cliente_id
                LEFT JOIN usuarios ve ON ve.id = v.vendedor_id
                INNER JOIN detalle_ventas d ON d.venta_id = v.id
                INNER JOIN productos p ON p.id = d.producto_id
                ORDER BY v.fecha_venta DESC, v.id DESC
                """);
    }

    public List<Sale> findSalesByClient(int clienteId) {
        return querySales("""
                SELECT v.id AS venta_id, v.total, v.fecha_venta,
                       c.id AS cliente_id, c.nombre AS cliente_nombre,
                       ve.id AS vendedor_id, ve.nombre AS vendedor_nombre,
                       d.id AS detalle_id, d.cantidad, d.precio_unitario, d.subtotal,
                       p.id AS producto_id, p.nombre AS producto_nombre
                FROM ventas v
                INNER JOIN usuarios c ON c.id = v.cliente_id
                LEFT JOIN usuarios ve ON ve.id = v.vendedor_id
                INNER JOIN detalle_ventas d ON d.venta_id = v.id
                INNER JOIN productos p ON p.id = d.producto_id
                WHERE v.cliente_id = ?
                ORDER BY v.fecha_venta DESC, v.id DESC
                """, clienteId);
    }

    private List<Sale> querySales(String sql, Object... params) {
        Map<Integer, Sale> sales = new LinkedHashMap<>();
        try (Connection connection = ConnectionManager.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            for (int i = 0; i < params.length; i++) {
                statement.setObject(i + 1, params[i]);
            }
            ResultSet resultSet = statement.executeQuery();
            while (resultSet.next()) {
                int saleId = resultSet.getInt("venta_id");
                Sale sale = sales.get(saleId);
                if (sale == null) {
                    sale = new Sale();
                    sale.setId(saleId);
                    sale.setTotal(resultSet.getBigDecimal("total"));
                    Timestamp fecha = resultSet.getTimestamp("fecha_venta");
                    if (fecha != null) {
                        sale.setFechaVenta(fecha.toLocalDateTime());
                    }
                    User cliente = new User();
                    cliente.setId(resultSet.getInt("cliente_id"));
                    cliente.setNombre(resultSet.getString("cliente_nombre"));
                    sale.setCliente(cliente);
                    int vendedorId = resultSet.getInt("vendedor_id");
                    if (!resultSet.wasNull()) {
                        User vendedor = new User();
                        vendedor.setId(vendedorId);
                        vendedor.setNombre(resultSet.getString("vendedor_nombre"));
                        sale.setVendedor(vendedor);
                    }
                    sales.put(saleId, sale);
                }

                SaleDetail detail = new SaleDetail();
                detail.setId(resultSet.getInt("detalle_id"));
                Product product = new Product();
                product.setId(resultSet.getInt("producto_id"));
                product.setNombre(resultSet.getString("producto_nombre"));
                detail.setProducto(product);
                detail.setCantidad(resultSet.getInt("cantidad"));
                detail.setPrecioUnitario(resultSet.getBigDecimal("precio_unitario"));
                detail.setSubtotal(resultSet.getBigDecimal("subtotal"));
                sale.getDetalles().add(detail);
            }
            return new ArrayList<>(sales.values());
        } catch (SQLException e) {
            throw new IllegalStateException("No fue posible consultar ventas", e);
        }
    }
}
