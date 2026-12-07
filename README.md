# Café Don Rosel — Sistema de Gestión Web

Sistema de información web desarrollado para el establecimiento **“Don Rosel”** (comercialización de café, cacao y productos derivados), orientado a la gestión de ventas, administración de reservas, control de inventario y seguimiento de pedidos/entregas.

## Características principales
- **Clientes (invitado y registrado):** consulta del catálogo, selección de presentación/cantidad, carrito de compras, registro de reservas especiales, consulta de historial/estado de pedidos y descarga de boleta en PDF.
- **Administrador:** gestión de productos y stock, validación de pagos y reservas, registro de ventas presenciales/manuales y exportación de reportes a Excel (`.xlsx`).

## Tecnologías utilizadas
- **Backend:** Java 17, Jakarta EE (Servlets y JSP), JSTL, Apache POI.
- **Servidor y construcción:** Apache Tomcat 10.1, Apache Maven.
- **Arquitectura y persistencia:** Patrón MVC y Patrón DAO con JDBC sobre MySQL.
- **Frontend:** HTML5, CSS3, JavaScript, Bootstrap 5.3 y Bootstrap Icons.

## Estructura del proyecto
- `proyectodonrosel/`: proyecto web Maven.
  - `src/main/java/org/example/`: paquetes `config`, `controller`, `dao`, `filter` y `model`.
  - `src/main/webapp/`: páginas JSP (`index.jsp`, `detalle_producto.jsp`, `carrito.jsp`, `mis_pedidos.jsp`, `admin_panel.jsp`, entre otras).
  - `pom.xml`: configuración de dependencias y empaquetado `.war`.

## Requisitos y puesta en marcha
1. Instalar **JDK 17**, **Apache Maven**, **Apache Tomcat 10.1** y **MySQL**.
2. Crear la base de datos `proyectodonrosel` en MySQL y ejecutar el script SQL de tablas y datos iniciales.
3. Verificar los parámetros de conexión en `Conexion.java` (`src/main/java/org/example/config/Conexion.java`).
4. Compilar el proyecto con `mvn clean package` y desplegarlo en **Apache Tomcat 10.1** (puerto `8080`).

## Información académica
- **Curso:** Desarrollo Web Integrado — UTP
- **Integrantes:** Mejia Diaz, Anthony · Zavaleta Pascual, Meyder Smit
