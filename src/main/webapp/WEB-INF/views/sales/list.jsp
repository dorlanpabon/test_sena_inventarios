<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Ventas" />
<jsp:include page="/WEB-INF/views/shared/header.jsp" />
<div class="space-y-6">
    <section class="rounded-[32px] border border-black/5 bg-white px-6 py-8 shadow-panel">
        <span class="inline-flex rounded-full bg-meli-blue/10 px-4 py-2 text-xs font-extrabold uppercase tracking-[0.24em] text-meli-blue">Seguimiento comercial</span>
        <h1 class="mt-4 text-4xl font-extrabold tracking-tight text-[#333333]">Ventas registradas</h1>
        <p class="mt-3 max-w-2xl text-sm font-medium text-slate-500">Consulta el historial operativo con resumen por cliente, vendedor y detalle de productos vendidos.</p>
    </section>

    <c:forEach var="sale" items="${sales}">
        <section class="market-card overflow-hidden rounded-[30px] border border-black/5 shadow-panel">
            <div class="flex flex-col gap-4 border-b border-slate-100 bg-white px-6 py-5 lg:flex-row lg:items-center lg:justify-between">
                <div class="space-y-2">
                    <div class="flex flex-wrap items-center gap-2">
                        <span class="rounded-full bg-[#eef5ff] px-3 py-1 text-[11px] font-extrabold uppercase tracking-[0.18em] text-meli-blue">Venta #${sale.id}</span>
                        <span class="text-sm font-semibold text-slate-500">${sale.fechaVenta}</span>
                    </div>
                    <div class="text-sm text-slate-500">Cliente: <span class="font-bold text-[#333333]">${sale.cliente.nombre}</span></div>
                    <div class="text-sm text-slate-500">Vendedor: <span class="font-bold text-[#333333]">${sale.vendedor != null ? sale.vendedor.nombre : 'Sin asignar'}</span></div>
                </div>
                <div class="rounded-[24px] bg-[#fff8c8] px-5 py-4 text-right">
                    <div class="text-[11px] font-extrabold uppercase tracking-[0.18em] text-[#7c6200]">Total</div>
                    <div class="mt-2 text-3xl font-extrabold text-[#333333]"><fmt:formatNumber value="${sale.total}" type="currency" currencySymbol="$" /></div>
                </div>
            </div>
            <div class="overflow-x-auto">
                <table class="min-w-full divide-y divide-slate-200 text-sm">
                    <thead class="bg-slate-50">
                    <tr class="text-left text-[11px] font-extrabold uppercase tracking-[0.18em] text-slate-500">
                        <th class="px-5 py-4">Producto</th>
                        <th class="px-5 py-4">Cantidad</th>
                        <th class="px-5 py-4">Precio unitario</th>
                        <th class="px-5 py-4">Subtotal</th>
                    </tr>
                    </thead>
                    <tbody class="divide-y divide-slate-100 bg-white">
                    <c:forEach var="detail" items="${sale.detalles}">
                        <tr>
                            <td class="px-5 py-4 font-bold text-[#333333]">${detail.producto.nombre}</td>
                            <td class="px-5 py-4 text-slate-600">${detail.cantidad}</td>
                            <td class="px-5 py-4 text-slate-600"><fmt:formatNumber value="${detail.precioUnitario}" type="currency" currencySymbol="$" /></td>
                            <td class="px-5 py-4 font-extrabold text-meli-blue"><fmt:formatNumber value="${detail.subtotal}" type="currency" currencySymbol="$" /></td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </section>
    </c:forEach>
</div>
<jsp:include page="/WEB-INF/views/shared/footer.jsp" />
