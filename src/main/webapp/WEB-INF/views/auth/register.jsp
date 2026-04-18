<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Registro" />
<jsp:include page="/WEB-INF/views/shared/header.jsp" />
<section class="mx-auto grid min-h-[72vh] max-w-5xl items-center gap-8 lg:grid-cols-[0.95fr_1.05fr]">
    <div class="space-y-5">
        <span class="inline-flex rounded-full bg-[#fff1bf] px-4 py-2 text-xs font-extrabold uppercase tracking-[0.25em] text-[#7c6200]">Alta de clientes</span>
        <h1 class="text-4xl font-extrabold leading-tight text-[#333333] lg:text-5xl">Crea cuentas limpias y manten el flujo de compra listo para operar.</h1>
        <p class="text-lg text-slate-600">El registro entra directo a una experiencia de compra moderna: catalogo visible, carrito simple e historial de pedidos.</p>
        <div class="rounded-[28px] border border-black/5 bg-white/90 p-6 shadow-panel">
            <div class="text-sm font-extrabold uppercase tracking-[0.16em] text-slate-500">Checklist</div>
            <ul class="mt-4 space-y-3 text-sm font-medium text-slate-700">
                <li class="flex items-center gap-3"><span class="h-2.5 w-2.5 rounded-full bg-meli-blue"></span>Correo unico para evitar duplicados</li>
                <li class="flex items-center gap-3"><span class="h-2.5 w-2.5 rounded-full bg-meli-blue"></span>Contrasena segura con hash BCrypt</li>
                <li class="flex items-center gap-3"><span class="h-2.5 w-2.5 rounded-full bg-meli-blue"></span>Ingreso directo al catalogo al completar el alta</li>
            </ul>
        </div>
    </div>

    <div class="market-card rounded-[32px] border border-black/5 p-8 shadow-panel">
        <div class="mb-8">
            <div class="text-sm font-extrabold uppercase tracking-[0.2em] text-slate-500">Registro</div>
            <h2 class="mt-3 text-3xl font-extrabold text-[#333333]">Crear cuenta</h2>
            <p class="mt-2 text-sm text-slate-500">Registra un nuevo cliente para navegar el catalogo y comprar.</p>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/registro" class="space-y-5">
            <div>
                <label class="mb-2 block text-sm font-bold text-slate-700">Nombre</label>
                <input class="w-full rounded-2xl border border-slate-200 bg-white px-4 py-3 text-sm text-slate-800 outline-none transition focus:border-meli-blue focus:ring-4 focus:ring-meli-blue/10" type="text" name="nombre" value="${nombre}" required>
            </div>
            <div>
                <label class="mb-2 block text-sm font-bold text-slate-700">Correo</label>
                <input class="w-full rounded-2xl border border-slate-200 bg-white px-4 py-3 text-sm text-slate-800 outline-none transition focus:border-meli-blue focus:ring-4 focus:ring-meli-blue/10" type="email" name="correo" value="${correo}" required>
            </div>
            <div>
                <label class="mb-2 block text-sm font-bold text-slate-700">Contrasena</label>
                <input class="w-full rounded-2xl border border-slate-200 bg-white px-4 py-3 text-sm text-slate-800 outline-none transition focus:border-meli-blue focus:ring-4 focus:ring-meli-blue/10" type="password" name="password" required>
            </div>
            <button class="w-full rounded-2xl bg-[#2d3277] px-4 py-3 text-sm font-extrabold text-white transition hover:bg-[#20245f]" type="submit">Crear cuenta</button>
        </form>
    </div>
</section>
<jsp:include page="/WEB-INF/views/shared/footer.jsp" />
