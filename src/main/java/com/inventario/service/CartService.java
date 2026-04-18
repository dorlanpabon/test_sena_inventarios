package com.inventario.service;

import com.inventario.dao.ProductDao;
import com.inventario.model.CartItem;
import com.inventario.model.Product;
import com.inventario.util.SessionUtil;
import jakarta.servlet.http.HttpSession;

import java.math.BigDecimal;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.Map;

public class CartService {
    private final ProductDao productDao = new ProductDao();

    @SuppressWarnings("unchecked")
    public Map<Integer, CartItem> getCart(HttpSession session) {
        Object current = session.getAttribute(SessionUtil.CART);
        if (current == null) {
            Map<Integer, CartItem> cart = new LinkedHashMap<>();
            session.setAttribute(SessionUtil.CART, cart);
            return cart;
        }
        return (Map<Integer, CartItem>) current;
    }

    public void addProduct(HttpSession session, int productId, int quantity) {
        Product product = productDao.findById(productId)
                .orElseThrow(() -> new IllegalArgumentException("Producto no encontrado"));
        if (!product.isActivo() || product.getStock() <= 0) {
            throw new IllegalArgumentException("El producto no esta disponible");
        }
        if (quantity <= 0) {
            throw new IllegalArgumentException("La cantidad debe ser mayor que cero");
        }
        Map<Integer, CartItem> cart = getCart(session);
        CartItem item = cart.get(productId);
        int requested = quantity + (item == null ? 0 : item.getCantidad());
        if (requested > product.getStock()) {
            throw new IllegalArgumentException("No hay stock suficiente para " + product.getNombre());
        }
        if (item == null) {
            cart.put(productId, new CartItem(product, quantity));
        } else {
            item.setCantidad(requested);
        }
    }

    public void updateProduct(HttpSession session, int productId, int quantity) {
        Map<Integer, CartItem> cart = getCart(session);
        if (quantity <= 0) {
            cart.remove(productId);
            return;
        }
        Product product = productDao.findById(productId)
                .orElseThrow(() -> new IllegalArgumentException("Producto no encontrado"));
        if (quantity > product.getStock()) {
            throw new IllegalArgumentException("No hay stock suficiente para " + product.getNombre());
        }
        CartItem item = cart.get(productId);
        if (item == null) {
            throw new IllegalArgumentException("El producto no esta en el carrito");
        }
        item.setCantidad(quantity);
        item.setProducto(product);
    }

    public void removeProduct(HttpSession session, int productId) {
        getCart(session).remove(productId);
    }

    public void clear(HttpSession session) {
        getCart(session).clear();
    }

    public Collection<CartItem> getItems(HttpSession session) {
        return getCart(session).values();
    }

    public BigDecimal getTotal(HttpSession session) {
        return getItems(session).stream()
                .map(CartItem::getSubtotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public boolean isEmpty(HttpSession session) {
        return getCart(session).isEmpty();
    }
}
