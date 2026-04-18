<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${pageTitle}</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Plus Jakarta Sans', 'sans-serif']
                    },
                    colors: {
                        meli: {
                            yellow: '#ffe600',
                            blue: '#3483fa',
                            ink: '#333333',
                            soft: '#f5f5f5',
                            line: '#e5e7eb',
                            cloud: '#f7f7f7'
                        }
                    },
                    boxShadow: {
                        panel: '0 16px 40px rgba(15, 23, 42, 0.08)',
                        float: '0 10px 30px rgba(52, 131, 250, 0.12)'
                    }
                }
            }
        };
    </script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles.css">
</head>
<body class="min-h-screen bg-[#f5f5f5] font-sans text-meli-ink antialiased">
<header class="sticky top-0 z-40 border-b border-black/5 bg-meli-yellow shadow-sm">
    <div class="mx-auto flex max-w-7xl flex-col gap-3 px-4 py-4 lg:flex-row lg:items-center lg:justify-between lg:px-6">
        <div class="flex items-center gap-4">
            <a href="${pageContext.request.contextPath}/productos" class="flex items-center gap-3 text-meli-ink no-underline">
                <div class="flex h-12 w-12 items-center justify-center rounded-2xl bg-meli-blue text-lg font-extrabold tracking-[0.2em] text-white shadow-float">SI</div>
                <div>
                    <div class="text-[11px] font-bold uppercase tracking-[0.24em] text-black/55">Marketplace backoffice</div>
                    <div class="text-xl font-extrabold leading-none">Sistema Inventario</div>
                </div>
            </a>
            <span class="hidden rounded-full bg-white/70 px-3 py-1 text-xs font-semibold text-black/60 lg:inline-flex">Operacion comercial</span>
        </div>

        <div class="flex flex-col gap-3 lg:flex-row lg:items-center lg:gap-4">
            <nav class="flex flex-wrap items-center gap-2 text-sm font-semibold">
                <a href="${pageContext.request.contextPath}/productos" class="rounded-full px-4 py-2 text-black/75 transition hover:bg-white/60 hover:text-black">Productos</a>
                <c:if test="${sessionScope.authUser != null && sessionScope.authUser.role.codigo == 'CLIENTE'}">
                    <a href="${pageContext.request.contextPath}/carrito" class="rounded-full px-4 py-2 text-black/75 transition hover:bg-white/60 hover:text-black">Carrito</a>
                    <a href="${pageContext.request.contextPath}/mis-compras" class="rounded-full px-4 py-2 text-black/75 transition hover:bg-white/60 hover:text-black">Mis compras</a>
                </c:if>
                <c:if test="${sessionScope.authUser != null && (sessionScope.authUser.role.codigo == 'ADMIN' || sessionScope.authUser.role.codigo == 'VENDEDOR')}">
                    <a href="${pageContext.request.contextPath}/ventas" class="rounded-full px-4 py-2 text-black/75 transition hover:bg-white/60 hover:text-black">Ventas</a>
                </c:if>
            </nav>

            <c:choose>
                <c:when test="${sessionScope.authUser != null}">
                    <div class="flex flex-wrap items-center gap-2">
                        <div class="inline-flex items-center gap-3 rounded-2xl bg-white/90 px-4 py-2 shadow-sm ring-1 ring-black/5">
                            <span class="rounded-full bg-meli-blue/10 px-3 py-1 text-[11px] font-bold uppercase tracking-[0.2em] text-meli-blue">${sessionScope.authUser.role.codigo}</span>
                            <span class="text-sm font-semibold text-black/80">${sessionScope.authUser.nombre}</span>
                        </div>
                        <form method="post" action="${pageContext.request.contextPath}/logout">
                            <button type="submit" class="rounded-2xl bg-[#2d3277] px-4 py-2 text-sm font-bold text-white transition hover:bg-[#20245f]">Salir</button>
                        </form>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="flex items-center gap-2">
                        <a href="${pageContext.request.contextPath}/login" class="rounded-2xl px-4 py-2 text-sm font-bold text-black/75 transition hover:bg-white/60">Iniciar sesion</a>
                        <a href="${pageContext.request.contextPath}/registro" class="rounded-2xl bg-[#2d3277] px-4 py-2 text-sm font-bold text-white transition hover:bg-[#20245f]">Registrarse</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</header>

<main class="mx-auto max-w-7xl px-4 py-6 lg:px-6 lg:py-8">
    <c:if test="${not empty flash}">
        <div class="mb-5 rounded-3xl border border-emerald-200 bg-emerald-50 px-5 py-4 text-sm font-semibold text-emerald-700 shadow-sm">${flash}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="mb-5 rounded-3xl border border-rose-200 bg-rose-50 px-5 py-4 text-sm font-semibold text-rose-700 shadow-sm">${error}</div>
    </c:if>
