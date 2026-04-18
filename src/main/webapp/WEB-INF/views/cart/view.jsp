<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Carrito" />
<jsp:include page="/WEB-INF/views/shared/header.jsp" />
<div class="space-y-6">
    <section class="rounded-[32px] border border-black/5 bg-white px-6 py-8 shadow-panel">
        <span class="inline-flex rounded-full bg-meli-blue/10 px-4 py-2 text-xs font-extrabold uppercase tracking-[0.24em] text-meli-blue">Pedido en curso</span>
        <h1 class="mt-4 text-4xl font-extrabold tracking-tight text-[#333333]">Carrito de compras</h1>
        <p class="mt-3 max-w-2xl text-sm font-medium text-slate-500">Ajusta cantidades y confirma el pedido con un resumen claro antes de cerrar la venta.</p>
    </section>

    <section class="market-card rounded-[32px] border border-black/5 p-6 shadow-panel">
        <c:choose>
            <c:when test="${empty items}">
                <div class="py-16 text-center">
                    <h2 class="text-2xl font-extrabold text-[#333333]">Carrito vacio</h2>
                    <p class="mt-3 text-sm text-slate-500">No tienes productos en el carrito.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="overflow-hidden rounded-[28px] border border-slate-200">
                    <table class="min-w-full divide-y divide-slate-200 text-sm">
                        <thead class="bg-slate-50">
                        <tr class="text-left text-[11px] font-extrabold uppercase tracking-[0.18em] text-slate-500">
                            <th class="px-5 py-4">Producto</th>
                            <th class="px-5 py-4">Precio</th>
                            <th class="px-5 py-4">Cantidad</th>
                            <th class="px-5 py-4">Subtotal</th>
                            <th class="px-5 py-4">Acciones</th>
                        </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100 bg-white">
                        <c:forEach var="item" items="${items}">
                            <tr>
                                <td class="px-5 py-4 font-bold text-[#333333]">${item.producto.nombre}</td>
                                <td class="px-5 py-4 font-semibold text-slate-600"><fmt:formatNumber value="${item.producto.precio}" type="currency" currencySymbol="$" /></td>
                                <td class="px-5 py-4">
                                    <form method="post" action="${pageContext.request.contextPath}/carrito/actualizar" class="grid gap-2 md:grid-cols-[96px_1fr]">
                                        <input type="hidden" name="productoId" value="${item.producto.id}">
                                        <input class="rounded-2xl border border-slate-200 bg-slate-50 px-4 py-3 text-sm font-bold outline-none transition focus:border-meli-blue focus:bg-white focus:ring-4 focus:ring-meli-blue/10" type="number" name="cantidad" min="1" max="${item.producto.stock}" value="${item.cantidad}">
                                        <button class="rounded-2xl bg-slate-100 px-4 py-3 text-sm font-extrabold text-slate-700 transition hover:bg-slate-200" type="submit">Actualizar</button>
                                    </form>
                                </td>
                                <td class="px-5 py-4 font-extrabold text-meli-blue"><fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="$" /></td>
                                <td class="px-5 py-4">
                                    <form method="post" action="${pageContext.request.contextPath}/carrito/eliminar">
                                        <input type="hidden" name="productoId" value="${item.producto.id}">
                                        <button class="rounded-2xl border border-rose-200 bg-rose-50 px-4 py-3 text-sm font-extrabold text-rose-700 transition hover:bg-rose-100" type="submit">Eliminar</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
                <div class="mt-6 flex flex-col gap-4 rounded-[28px] bg-[#fff8c8] px-6 py-5 lg:flex-row lg:items-center lg:justify-between">
                    <div>
                        <div class="text-xs font-extrabold uppercase tracking-[0.18em] text-[#7c6200]">Total del pedido</div>
                        <div class="mt-2 text-3xl font-extrabold text-[#333333]"><fmt:formatNumber value="${total}" type="currency" currencySymbol="$" /></div>
                    </div>
                    <form method="post" action="${pageContext.request.contextPath}/ventas/confirmar">
                        <button class="rounded-2xl bg-meli-blue px-6 py-3 text-sm font-extrabold text-white transition hover:bg-[#2968c8]" type="submit">Confirmar compra</button>
                    </form>
                </div>
            </c:otherwise>
        </c:choose>
    </section>
</div>
<jsp:include page="/WEB-INF/views/shared/footer.jsp" />
