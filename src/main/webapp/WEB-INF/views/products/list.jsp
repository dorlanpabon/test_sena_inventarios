<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Productos" />
<jsp:include page="/WEB-INF/views/shared/header.jsp" />
<div class="space-y-6">
    <section class="overflow-hidden rounded-[32px] border border-black/5 bg-white shadow-panel">
        <div class="grid gap-8 bg-gradient-to-r from-[#fff7bf] via-[#fff2a8] to-[#ffe26c] px-6 py-8 lg:grid-cols-[1.3fr_0.7fr] lg:px-8">
            <div class="space-y-4">
                <span class="inline-flex rounded-full bg-white/70 px-4 py-2 text-xs font-extrabold uppercase tracking-[0.24em] text-[#6a5500]">Catalogo en vivo</span>
                <h1 class="max-w-3xl text-4xl font-extrabold leading-tight text-[#333333] lg:text-5xl">Administra productos con una vitrina clara, rapida y lista para vender.</h1>
                <p class="max-w-2xl text-base font-medium text-black/65">Consulta disponibilidad, filtra por categoria y actua sobre el inventario desde una interfaz inspirada en marketplaces de alto trafico.</p>
            </div>
            <div class="grid grid-cols-2 gap-3 self-end">
                <div class="rounded-[28px] bg-white/90 p-4 shadow-sm ring-1 ring-black/5">
                    <div class="text-xs font-extrabold uppercase tracking-[0.2em] text-slate-500">Activos</div>
                    <div class="mt-3 text-3xl font-extrabold text-[#333333]">${products.size()}</div>
                </div>
                <div class="rounded-[28px] bg-[#2d3277] p-4 text-white shadow-sm">
                    <div class="text-xs font-extrabold uppercase tracking-[0.2em] text-white/65">Estado</div>
                    <div class="mt-3 text-lg font-extrabold">Sincronizado</div>
                </div>
            </div>
        </div>
    </section>

    <section class="rounded-[28px] border border-black/5 bg-white p-5 shadow-panel">
        <div class="flex flex-col gap-4 lg:flex-row lg:items-end lg:justify-between">
            <form method="get" action="${pageContext.request.contextPath}/productos" class="grid flex-1 gap-3 lg:grid-cols-[1.7fr_1fr_auto_auto]">
                <div>
                    <label class="mb-2 block text-xs font-extrabold uppercase tracking-[0.18em] text-slate-500">Buscar</label>
                    <input class="w-full rounded-2xl border border-slate-200 bg-slate-50 px-4 py-3 text-sm outline-none transition focus:border-meli-blue focus:bg-white focus:ring-4 focus:ring-meli-blue/10" type="text" name="q" value="${searchTerm}" placeholder="Nombre o descripcion">
                </div>
                <div>
                    <label class="mb-2 block text-xs font-extrabold uppercase tracking-[0.18em] text-slate-500">Categoria</label>
                    <select class="w-full rounded-2xl border border-slate-200 bg-slate-50 px-4 py-3 text-sm outline-none transition focus:border-meli-blue focus:bg-white focus:ring-4 focus:ring-meli-blue/10" name="categoriaId">
                        <option value="">Todas</option>
                        <c:forEach var="category" items="${categories}">
                            <option value="${category.id}" ${selectedCategoryId != null && selectedCategoryId == category.id ? 'selected="selected"' : ''}>${category.nombre}</option>
                        </c:forEach>
                    </select>
                </div>
                <button class="rounded-2xl bg-meli-blue px-5 py-3 text-sm font-extrabold text-white transition hover:bg-[#2968c8]" type="submit">Filtrar</button>
                <a class="rounded-2xl bg-slate-100 px-5 py-3 text-center text-sm font-extrabold text-slate-700 transition hover:bg-slate-200" href="${pageContext.request.contextPath}/productos">Limpiar</a>
            </form>
            <c:if test="${sessionScope.authUser != null && sessionScope.authUser.role.codigo == 'ADMIN'}">
                <a class="rounded-2xl bg-[#2d3277] px-5 py-3 text-center text-sm font-extrabold text-white transition hover:bg-[#20245f]" href="${pageContext.request.contextPath}/productos/nuevo">Nuevo producto</a>
            </c:if>
        </div>
    </section>

    <section class="grid gap-4 md:grid-cols-2 xl:grid-cols-3">
        <c:forEach var="product" items="${products}">
            <article class="market-card overflow-hidden rounded-[28px] border border-black/5 shadow-panel transition duration-200 hover:-translate-y-1 hover:shadow-float">
                <div class="border-b border-black/5 bg-white px-5 py-5">
                    <div class="flex items-start justify-between gap-4">
                        <div>
                            <span class="inline-flex rounded-full bg-slate-100 px-3 py-1 text-[11px] font-extrabold uppercase tracking-[0.18em] text-slate-600">${product.categoria.nombre}</span>
                            <h3 class="mt-4 text-2xl font-extrabold tracking-tight text-[#333333]">${product.nombre}</h3>
                        </div>
                        <span class="rounded-full px-3 py-1 text-[11px] font-extrabold uppercase tracking-[0.18em] ${product.activo ? 'bg-emerald-50 text-emerald-700' : 'bg-amber-50 text-amber-700'}">${product.activo ? 'Activo' : 'Inactivo'}</span>
                    </div>
                    <p class="mt-4 min-h-[72px] text-sm leading-6 text-slate-500">${product.descripcion}</p>
                </div>
                <div class="space-y-4 bg-white/80 px-5 py-5">
                    <div class="flex items-center justify-between rounded-2xl bg-slate-50 px-4 py-3">
                        <span class="text-xs font-extrabold uppercase tracking-[0.18em] text-slate-500">Stock</span>
                        <span class="text-lg font-extrabold text-[#333333]">${product.stock}</span>
                    </div>
                    <div class="flex items-center justify-between rounded-2xl bg-[#eef5ff] px-4 py-3">
                        <span class="text-xs font-extrabold uppercase tracking-[0.18em] text-meli-blue">Precio</span>
                        <span class="text-2xl font-extrabold text-meli-blue"><fmt:formatNumber value="${product.precio}" type="currency" currencySymbol="$" /></span>
                    </div>

                    <c:if test="${sessionScope.authUser != null && sessionScope.authUser.role.codigo == 'CLIENTE'}">
                        <form method="post" action="${pageContext.request.contextPath}/carrito/agregar" class="grid grid-cols-[96px_1fr] gap-2">
                            <input type="hidden" name="productoId" value="${product.id}">
                            <input class="rounded-2xl border border-slate-200 bg-slate-50 px-4 py-3 text-sm font-bold outline-none transition focus:border-meli-blue focus:bg-white focus:ring-4 focus:ring-meli-blue/10" type="number" name="cantidad" min="1" max="${product.stock}" value="1">
                            <button class="rounded-2xl bg-meli-blue px-4 py-3 text-sm font-extrabold text-white transition hover:bg-[#2968c8]" type="submit">Agregar al carrito</button>
                        </form>
                    </c:if>

                    <c:if test="${sessionScope.authUser != null && sessionScope.authUser.role.codigo == 'ADMIN'}">
                        <div class="grid grid-cols-2 gap-2">
                            <a class="rounded-2xl border border-slate-200 bg-white px-4 py-3 text-center text-sm font-extrabold text-slate-700 transition hover:border-slate-300 hover:bg-slate-50" href="${pageContext.request.contextPath}/productos/editar?id=${product.id}">Editar</a>
                            <form method="post" action="${pageContext.request.contextPath}/productos/eliminar">
                                <input type="hidden" name="id" value="${product.id}">
                                <button class="w-full rounded-2xl border border-rose-200 bg-rose-50 px-4 py-3 text-sm font-extrabold text-rose-700 transition hover:bg-rose-100" type="submit">Desactivar</button>
                            </form>
                        </div>
                    </c:if>
                </div>
            </article>
        </c:forEach>
    </section>

    <c:if test="${empty products}">
        <section class="rounded-[28px] border border-dashed border-slate-300 bg-white px-6 py-14 text-center shadow-sm">
            <div class="mx-auto max-w-xl">
                <h2 class="text-2xl font-extrabold text-[#333333]">Sin coincidencias</h2>
                <p class="mt-3 text-sm text-slate-500">No se encontraron productos con los filtros actuales. Ajusta la busqueda o limpia los filtros para volver al catalogo completo.</p>
            </div>
        </section>
    </c:if>
</div>
<jsp:include page="/WEB-INF/views/shared/footer.jsp" />
