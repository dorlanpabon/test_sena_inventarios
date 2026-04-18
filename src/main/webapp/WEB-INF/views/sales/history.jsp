<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Mis compras" />
<jsp:include page="/WEB-INF/views/shared/header.jsp" />
<div class="space-y-6">
    <section class="rounded-[32px] border border-black/5 bg-white px-6 py-8 shadow-panel">
        <span class="inline-flex rounded-full bg-[#fff1bf] px-4 py-2 text-xs font-extrabold uppercase tracking-[0.24em] text-[#7c6200]">Historial del cliente</span>
        <h1 class="mt-4 text-4xl font-extrabold tracking-tight text-[#333333]">Mis compras</h1>
        <p class="mt-3 max-w-2xl text-sm font-medium text-slate-500">Revisa cada pedido confirmado con el detalle de productos y el total pagado.</p>
    </section>

    <c:choose>
        <c:when test="${empty sales}">
            <section class="rounded-[32px] border border-dashed border-slate-300 bg-white px-6 py-14 text-center shadow-sm">
                <h2 class="text-2xl font-extrabold text-[#333333]">Todavia no hay compras</h2>
                <p class="mt-3 text-sm text-slate-500">Cuando confirmes un pedido, aparecera aqui con su detalle y total.</p>
            </section>
        </c:when>
        <c:otherwise>
            <c:forEach var="sale" items="${sales}">
                <section class="market-card overflow-hidden rounded-[30px] border border-black/5 shadow-panel">
                    <div class="flex flex-col gap-4 border-b border-slate-100 bg-white px-6 py-5 lg:flex-row lg:items-center lg:justify-between">
                        <div class="space-y-2">
                            <span class="rounded-full bg-[#eef5ff] px-3 py-1 text-[11px] font-extrabold uppercase tracking-[0.18em] text-meli-blue">Venta #${sale.id}</span>
                            <div class="text-sm font-semibold text-slate-500">Fecha: ${sale.fechaVenta}</div>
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
                                <th class="px-5 py-4">Subtotal</th>
                            </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 bg-white">
                            <c:forEach var="detail" items="${sale.detalles}">
                                <tr>
                                    <td class="px-5 py-4 font-bold text-[#333333]">${detail.producto.nombre}</td>
                                    <td class="px-5 py-4 text-slate-600">${detail.cantidad}</td>
                                    <td class="px-5 py-4 font-extrabold text-meli-blue"><fmt:formatNumber value="${detail.subtotal}" type="currency" currencySymbol="$" /></td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </section>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>
<jsp:include page="/WEB-INF/views/shared/footer.jsp" />
