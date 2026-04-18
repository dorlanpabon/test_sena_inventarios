<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Formulario de producto" />
<jsp:include page="/WEB-INF/views/shared/header.jsp" />
<div class="mx-auto max-w-5xl space-y-6">
    <section class="rounded-[32px] border border-black/5 bg-gradient-to-r from-[#fff8c8] to-[#ffe991] px-6 py-8 shadow-panel">
        <span class="inline-flex rounded-full bg-white/75 px-4 py-2 text-xs font-extrabold uppercase tracking-[0.24em] text-[#6a5500]">Gestion de catalogo</span>
        <h1 class="mt-4 text-4xl font-extrabold tracking-tight text-[#333333]">${product.id > 0 ? 'Editar producto' : 'Nuevo producto'}</h1>
        <p class="mt-3 max-w-2xl text-sm font-medium text-black/65">Mantiene el inventario ordenado con una carga clara de nombre, categoria, precio, stock y disponibilidad.</p>
    </section>

    <section class="market-card rounded-[32px] border border-black/5 p-6 shadow-panel lg:p-8">
        <form method="post" action="${formAction}" class="grid gap-5 md:grid-cols-2">
            <c:if test="${product.id > 0}">
                <input type="hidden" name="id" value="${product.id}">
            </c:if>
            <div class="md:col-span-2">
                <label class="mb-2 block text-xs font-extrabold uppercase tracking-[0.18em] text-slate-500">Nombre</label>
                <input class="w-full rounded-2xl border border-slate-200 bg-slate-50 px-4 py-3 text-sm outline-none transition focus:border-meli-blue focus:bg-white focus:ring-4 focus:ring-meli-blue/10" type="text" name="nombre" value="${product.nombre}" required>
            </div>
            <div class="md:col-span-2">
                <label class="mb-2 block text-xs font-extrabold uppercase tracking-[0.18em] text-slate-500">Descripcion</label>
                <textarea class="min-h-[140px] w-full rounded-2xl border border-slate-200 bg-slate-50 px-4 py-3 text-sm outline-none transition focus:border-meli-blue focus:bg-white focus:ring-4 focus:ring-meli-blue/10" name="descripcion">${product.descripcion}</textarea>
            </div>
            <div>
                <label class="mb-2 block text-xs font-extrabold uppercase tracking-[0.18em] text-slate-500">Precio</label>
                <input class="w-full rounded-2xl border border-slate-200 bg-slate-50 px-4 py-3 text-sm outline-none transition focus:border-meli-blue focus:bg-white focus:ring-4 focus:ring-meli-blue/10" type="number" step="0.01" name="precio" value="${product.precio}" required>
            </div>
            <div>
                <label class="mb-2 block text-xs font-extrabold uppercase tracking-[0.18em] text-slate-500">Stock</label>
                <input class="w-full rounded-2xl border border-slate-200 bg-slate-50 px-4 py-3 text-sm outline-none transition focus:border-meli-blue focus:bg-white focus:ring-4 focus:ring-meli-blue/10" type="number" name="stock" min="0" value="${product.stock}" required>
            </div>
            <div>
                <label class="mb-2 block text-xs font-extrabold uppercase tracking-[0.18em] text-slate-500">Categoria</label>
                <select class="w-full rounded-2xl border border-slate-200 bg-slate-50 px-4 py-3 text-sm outline-none transition focus:border-meli-blue focus:bg-white focus:ring-4 focus:ring-meli-blue/10" name="categoriaId" required>
                    <option value="">Selecciona una categoria</option>
                    <c:forEach var="category" items="${categories}">
                        <option value="${category.id}" ${product.categoria != null && product.categoria.id == category.id ? 'selected="selected"' : ''}>${category.nombre}</option>
                    </c:forEach>
                </select>
            </div>
            <div class="flex items-end">
                <label class="inline-flex items-center gap-3 rounded-2xl border border-slate-200 bg-slate-50 px-4 py-3 text-sm font-bold text-slate-700">
                    <input class="h-4 w-4 rounded border-slate-300 text-meli-blue focus:ring-meli-blue" type="checkbox" name="activo" value="true" ${product.activo || product.id == 0 ? 'checked="checked"' : ''}>
                    Producto activo
                </label>
            </div>
            <div class="flex flex-wrap gap-3 md:col-span-2">
                <button class="rounded-2xl bg-meli-blue px-5 py-3 text-sm font-extrabold text-white transition hover:bg-[#2968c8]" type="submit">Guardar</button>
                <a class="rounded-2xl bg-slate-100 px-5 py-3 text-sm font-extrabold text-slate-700 transition hover:bg-slate-200" href="${pageContext.request.contextPath}/productos">Cancelar</a>
            </div>
        </form>
    </section>
</div>
<jsp:include page="/WEB-INF/views/shared/footer.jsp" />
