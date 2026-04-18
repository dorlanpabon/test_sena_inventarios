# Sistema Inventario Web

Aplicación web en Java construida con `Servlets + JSP/JSTL + JDBC + MySQL/MariaDB`, empaquetada como `WAR` para desplegar en `Apache Tomcat 10`.

El sistema cubre:

- registro e inicio de sesión
- roles `ADMIN`, `CLIENTE` y `VENDEDOR`
- gestión de productos
- carrito de compras
- registro de ventas
- historial de compras
- interfaz web estilizada con `Tailwind CSS`

## 1. Tecnologías

- Java 17+
- Maven 3.9+
- Jakarta Servlet API 6
- JSP + JSTL
- MySQL 8+ o MariaDB compatible
- Apache Tomcat 10.x
- BCrypt para contraseñas

## 2. Requisitos previos

Antes de ejecutar el proyecto debes tener instalado:

- `JDK 17` o superior
- `Maven`
- `MySQL` o `MariaDB`
- `Apache Tomcat 10`

Comandos útiles para validar instalación:

```powershell
java -version
javac -version
mvn -version
```

Para MySQL o MariaDB puedes validar con:

```powershell
mysql --version
```

## 3. Estructura del proyecto

```text
src/main/java/com/inventario
  controller/   -> Servlets y filtro de autenticación
  dao/          -> Acceso a datos JDBC
  model/        -> Entidades del dominio
  service/      -> Reglas de negocio
  util/         -> Conexión, sesión, vistas y seguridad

src/main/resources/
  application.properties

src/main/webapp/
  WEB-INF/views/ -> JSP
  styles.css     -> estilos base

database.sql
scripts/
  import-database.ps1
  deploy-tomcat.ps1
```

## 4. Configuración de base de datos

El script principal está en:

- [database.sql](/D:/Usuario/Descargas/test_sena_inventarios/database.sql)

La conexión JDBC está en:

- [application.properties](/D:/Usuario/Descargas/test_sena_inventarios/src/main/resources/application.properties)

Contenido actual:

```properties
db.url=jdbc:mysql://localhost:3306/sistema_inventario?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
db.username=root
db.password=
db.driver=com.mysql.cj.jdbc.Driver
```

Si tu base usa otro usuario, contraseña o puerto, modifica ese archivo antes de ejecutar la app.

## 5. Instalación paso a paso

### 5.1 Clonar o abrir el proyecto

Si ya estás dentro del proyecto local, puedes omitir este paso.

### 5.2 Crear la base de datos

Opción manual:

```powershell
mysql -u root < database.sql
```

Opción con script PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\import-database.ps1 -User root
```

Si tienes contraseña:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\import-database.ps1 -User root -Password TU_PASSWORD
```

### 5.3 Verificar usuarios semilla

El sistema crea estos usuarios por defecto:

- `admin@inventario.com` / `password`
- `cliente@inventario.com` / `password`
- `vendedor@inventario.com` / `password`

## 6. Compilación del proyecto

Para generar el `WAR`:

```powershell
mvn clean package
```

El artefacto se genera en:

- [target/sistema-inventario-web.war](/D:/Usuario/Descargas/test_sena_inventarios/target/sistema-inventario-web.war)

## 7. Ejecución local

### Opción A: despliegue manual en Tomcat

1. Copia el archivo `target/sistema-inventario-web.war` a la carpeta `webapps` de Tomcat.
2. Inicia Tomcat.
3. Abre:

```text
http://localhost:8080/sistema-inventario-web
```

### Opción B: usar el script incluido

Script:

- [scripts/deploy-tomcat.ps1](/D:/Usuario/Descargas/test_sena_inventarios/scripts/deploy-tomcat.ps1)

Ejemplo:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\deploy-tomcat.ps1 -TomcatHome "C:\apache-tomcat-10.1.54" -StartTomcat
```

Si usas `TOMCAT_HOME` como variable de entorno:

```powershell
$env:TOMCAT_HOME="C:\apache-tomcat-10.1.54"
powershell -ExecutionPolicy Bypass -File .\scripts\deploy-tomcat.ps1 -StartTomcat
```

## 8. Despliegue

### 8.1 Despliegue local

Flujo recomendado:

1. Configurar base de datos en `application.properties`
2. Importar `database.sql`
3. Ejecutar:

```powershell
mvn clean package
```

4. Copiar `target/sistema-inventario-web.war` a Tomcat
5. Iniciar Tomcat
6. Abrir la aplicación

### 8.2 Despliegue en otro servidor

Para mover la app a otro equipo o servidor:

1. Instala `JDK`, `Tomcat` y `MySQL/MariaDB`
2. Copia el proyecto o solo el `WAR`
3. Ejecuta el script `database.sql`
4. Ajusta `application.properties`
5. Despliega el `WAR` en Tomcat

## 9. Rutas principales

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

## 10. Flujo funcional esperado

### Cliente

- puede registrarse
- puede iniciar sesión
- puede ver catálogo
- puede agregar productos al carrito
- puede confirmar compras
- puede consultar su historial

### Admin

- puede iniciar sesión
- puede crear productos
- puede editar productos
- puede desactivar productos
- puede consultar ventas

### Vendedor

- puede iniciar sesión
- puede consultar ventas registradas

## 11. Scripts incluidos

### Importar base de datos

- [scripts/import-database.ps1](/D:/Usuario/Descargas/test_sena_inventarios/scripts/import-database.ps1)

Ejemplo:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\import-database.ps1 -User root -Password TU_PASSWORD
```

### Copiar WAR y arrancar Tomcat

- [scripts/deploy-tomcat.ps1](/D:/Usuario/Descargas/test_sena_inventarios/scripts/deploy-tomcat.ps1)

Ejemplo:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\deploy-tomcat.ps1 -TomcatHome "C:\Users\TU_USUARIO\scoop\apps\tomcat10\current" -StartTomcat
```

## 12. Complicaciones y problemas comunes

### Maven no se reconoce

Síntoma:

```text
mvn : The term 'mvn' is not recognized
```

Solución:

- instala Maven
- asegúrate de agregarlo al `PATH`
- vuelve a validar con `mvn -version`

### La aplicación abre pero da error 500

Causas comunes:

- la base `sistema_inventario` no existe
- credenciales incorrectas en `application.properties`
- Tomcat está usando un `WAR` viejo

Solución:

1. vuelve a importar [database.sql](/D:/Usuario/Descargas/test_sena_inventarios/database.sql)
2. revisa [application.properties](/D:/Usuario/Descargas/test_sena_inventarios/src/main/resources/application.properties)
3. ejecuta:

```powershell
mvn clean package
```

4. elimina la carpeta expandida de la app en `webapps/sistema-inventario-web`
5. vuelve a copiar el `WAR`
6. reinicia Tomcat

### MySQL no conecta

Síntoma:

```text
Unknown database 'sistema_inventario'
```

o errores de autenticación.

Solución:

- importa `database.sql`
- verifica usuario, contraseña y puerto
- confirma que MySQL/MariaDB esté levantado

### Tomcat no arranca

Causas comunes:

- `CATALINA_HOME` mal definido
- `CATALINA_BASE` mal definido
- puerto `8080` ocupado

Solución:

- revisa la configuración de Tomcat
- valida si el puerto está ocupado:

```powershell
Get-NetTCPConnection -LocalPort 8080
```

- cambia el puerto en `server.xml` si hace falta

### Cambios de interfaz no aparecen

Causa común:

- Tomcat sigue usando un despliegue anterior expandido

Solución:

1. detener Tomcat
2. eliminar la carpeta `webapps/sistema-inventario-web`
3. copiar otra vez el `WAR`
4. iniciar Tomcat

## 13. Git

El repositorio ya incluye:

- [.gitignore](/D:/Usuario/Descargas/test_sena_inventarios/.gitignore)

Se ignoran:

- `target/`
- artefactos de IDE
- logs
- archivos temporales de contenedores servlet

## 14. Estado actual del proyecto

Actualmente el proyecto:

- compila correctamente con Maven
- genera `WAR`
- despliega en Tomcat 10
- se conecta a MySQL/MariaDB
- incluye usuarios semilla
- tiene interfaz en Tailwind CSS

## 15. Comandos rápidos

### Compilar

```powershell
mvn clean package
```

### Importar base

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\import-database.ps1 -User root
```

### Desplegar y arrancar

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\deploy-tomcat.ps1 -TomcatHome "C:\ruta\de\tomcat" -StartTomcat
```

### URL local

```text
http://localhost:8080/sistema-inventario-web
```
