package com.inventario.service;

import com.inventario.model.CartItem;
import com.inventario.model.RoleType;
import com.inventario.model.Sale;
import com.inventario.model.SaleDetail;
import com.inventario.model.User;
import com.inventario.dao.SaleDao;
import jakarta.servlet.http.HttpSession;

import java.math.BigDecimal;
import java.util.List;
import java.util.stream.Collectors;

public class SaleService {
    private final SaleDao saleDao = new SaleDao();
    private final CartService cartService = new CartService();

    public void checkout(User buyer, HttpSession session) {
        if (cartService.isEmpty(session)) {
            throw new IllegalArgumentException("El carrito esta vacio");
        }
        Sale sale = new Sale();
        sale.setCliente(buyer);
        if (buyer.getRole() != null && buyer.getRole().getNombre() == RoleType.VENDEDOR) {
            sale.setVendedor(buyer);
        }
        List<SaleDetail> details = cartService.getItems(session).stream().map(this::toDetail).collect(Collectors.toList());
        sale.setDetalles(details);
        BigDecimal total = details.stream()
                .map(SaleDetail::getSubtotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        sale.setTotal(total);
        saleDao.createSale(sale);
        cartService.clear(session);
    }

    public List<Sale> listAll() {
        return saleDao.findAllSales();
    }

    public List<Sale> listByClient(int clientId) {
        return saleDao.findSalesByClient(clientId);
    }

    private SaleDetail toDetail(CartItem item) {
        SaleDetail detail = new SaleDetail();
        detail.setProducto(item.getProducto());
        detail.setCantidad(item.getCantidad());
        detail.setPrecioUnitario(item.getProducto().getPrecio());
        detail.setSubtotal(item.getSubtotal());
        return detail;
    }
}
