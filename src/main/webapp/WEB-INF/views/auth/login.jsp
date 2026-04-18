<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Iniciar sesion" />
<jsp:include page="/WEB-INF/views/shared/header.jsp" />
<section class="grid min-h-[72vh] items-center gap-8 lg:grid-cols-[1.15fr_0.85fr]">
    <div class="space-y-6">
        <span class="inline-flex rounded-full bg-meli-blue/10 px-4 py-2 text-xs font-extrabold uppercase tracking-[0.25em] text-meli-blue">Acceso operativo</span>
        <div class="space-y-4">
            <h1 class="max-w-2xl text-4xl font-extrabold leading-tight text-[#333333] lg:text-6xl">Controla inventario, ventas y experiencia de compra desde una sola aplicacion.</h1>
            <p class="max-w-2xl text-lg text-slate-600">Una interfaz inspirada en marketplaces modernos: rapida, clara y pensada para operar catalogo, pedidos y seguimiento diario sin ruido.</p>
        </div>
        <div class="grid gap-4 sm:grid-cols-3">
            <div class="market-card rounded-[28px] border border-black/5 p-5 shadow-panel">
                <div class="text-sm font-bold text-slate-500">Catalogo</div>
                <div class="mt-3 text-3xl font-extrabold text-[#333333]">Live</div>
                <p class="mt-2 text-sm text-slate-500">Productos visibles, stock y precio centralizados.</p>
            </div>
            <div class="market-card rounded-[28px] border border-black/5 p-5 shadow-panel">
                <div class="text-sm font-bold text-slate-500">Carrito</div>
                <div class="mt-3 text-3xl font-extrabold text-[#333333]">Simple</div>
                <p class="mt-2 text-sm text-slate-500">Compra fluida para cliente con resumen inmediato.</p>
            </div>
            <div class="market-card rounded-[28px] border border-black/5 p-5 shadow-panel">
                <div class="text-sm font-bold text-slate-500">Ventas</div>
                <div class="mt-3 text-3xl font-extrabold text-[#333333]">Track</div>
                <p class="mt-2 text-sm text-slate-500">Historial y seguimiento operativo sin friccion.</p>
            </div>
        </div>
    </div>

    <div class="market-card market-panel rounded-[32px] border border-black/5 p-8 shadow-panel">
        <div class="mb-8">
            <div class="text-sm font-extrabold uppercase tracking-[0.2em] text-slate-500">Iniciar sesion</div>
            <h2 class="mt-3 text-3xl font-extrabold text-[#333333]">Bienvenido de nuevo</h2>
            <p class="mt-2 text-sm text-slate-500">Ingresa con tu correo para entrar a tu area de trabajo.</p>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/login" class="space-y-5">
            <div>
                <label class="mb-2 block text-sm font-bold text-slate-700">Correo</label>
                <input class="w-full rounded-2xl border border-slate-200 bg-white px-4 py-3 text-sm text-slate-800 outline-none transition focus:border-meli-blue focus:ring-4 focus:ring-meli-blue/10" type="email" name="correo" value="${correo}" required>
            </div>
            <div>
                <label class="mb-2 block text-sm font-bold text-slate-700">Contrasena</label>
                <input class="w-full rounded-2xl border border-slate-200 bg-white px-4 py-3 text-sm text-slate-800 outline-none transition focus:border-meli-blue focus:ring-4 focus:ring-meli-blue/10" type="password" name="password" required>
            </div>
            <button class="w-full rounded-2xl bg-meli-blue px-4 py-3 text-sm font-extrabold text-white shadow-float transition hover:bg-[#2968c8]" type="submit">Entrar al sistema</button>
        </form>
    </div>
</section>
<jsp:include page="/WEB-INF/views/shared/footer.jsp" />
