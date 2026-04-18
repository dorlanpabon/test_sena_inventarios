# Sistema Inventario Web

Proyecto Java web con `Servlets + JSP/JSTL + Tomcat 10 + MySQL` para:

- registro de usuarios
- inicio y cierre de sesion
- roles `ADMIN`, `CLIENTE`, `VENDEDOR`
- gestion de productos
- carrito de compras
- ventas e historial de compras

## Requisitos

- JDK 17
- Maven 3.9+
- Apache Tomcat 10.x
- MySQL 8+

## Configuracion de base de datos

1. Ejecuta el script [`database.sql`](/D:/Usuario/Descargas/test_sena_inventarios/database.sql).
2. Ajusta credenciales en [`src/main/resources/application.properties`](/D:/Usuario/Descargas/test_sena_inventarios/src/main/resources/application.properties).

Usuarios semilla:

- `admin@inventario.com` / `password`
- `cliente@inventario.com` / `password`
- `vendedor@inventario.com` / `password`

## Compilar y desplegar

1. Ejecuta `mvn clean package`.
2. Toma el WAR generado en `target/sistema-inventario-web.war`.
3. Despliegalo en Tomcat 10.
4. Abre `http://localhost:8080/sistema-inventario-web`.

## Flujo rapido en Windows

1. Importa la base:
   `powershell -ExecutionPolicy Bypass -File .\scripts\import-database.ps1 -User root -Password TU_PASSWORD`
2. Compila:
   `mvn -U -DskipTests package`
3. Define `TOMCAT_HOME` o pasa la ruta manualmente:
   `powershell -ExecutionPolicy Bypass -File .\scripts\deploy-tomcat.ps1 -TomcatHome "C:\apache-tomcat-10.1.39" -StartTomcat`
4. Abre:
   `http://localhost:8080/sistema-inventario-web`

## Rutas principales

- `/registro`
- `/login`
- `/logout`
- `/productos`
- `/productos/nuevo`
- `/productos/editar?id=1`
- `/productos/eliminar`
- `/carrito`
- `/carrito/agregar`
- `/carrito/actualizar`
- `/carrito/eliminar`
- `/ventas`
- `/ventas/confirmar`
- `/mis-compras`

## Notas

- El catalogo es publico, pero comprar requiere sesion de `CLIENTE`.
- La administracion de productos solo esta habilitada para `ADMIN`.
- El listado global de ventas esta habilitado para `ADMIN` y `VENDEDOR`.
- No incluye pasarela de pago ni API REST en esta version.
