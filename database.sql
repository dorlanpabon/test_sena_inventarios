CREATE DATABASE IF NOT EXISTS sistema_inventario CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sistema_inventario;

DROP TABLE IF EXISTS detalle_ventas;
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS categorias;
DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS roles;

CREATE TABLE roles (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(120) NOT NULL,
    correo VARCHAR(160) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    rol_id INT NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_creacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_usuarios_roles FOREIGN KEY (rol_id) REFERENCES roles (id)
);

CREATE TABLE categorias (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE productos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    categoria_id INT NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_creacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_productos_categorias FOREIGN KEY (categoria_id) REFERENCES categorias (id),
    INDEX idx_productos_estado_stock (activo, stock),
    INDEX idx_productos_categoria (categoria_id)
);

CREATE TABLE ventas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cliente_id INT NOT NULL,
    vendedor_id INT NULL,
    total DECIMAL(10,2) NOT NULL,
    fecha_venta TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_ventas_cliente FOREIGN KEY (cliente_id) REFERENCES usuarios (id),
    CONSTRAINT fk_ventas_vendedor FOREIGN KEY (vendedor_id) REFERENCES usuarios (id),
    INDEX idx_ventas_cliente (cliente_id),
    INDEX idx_ventas_fecha (fecha_venta)
);

CREATE TABLE detalle_ventas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    venta_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_detalle_venta FOREIGN KEY (venta_id) REFERENCES ventas (id),
    CONSTRAINT fk_detalle_producto FOREIGN KEY (producto_id) REFERENCES productos (id)
);

INSERT INTO roles (nombre) VALUES
('ADMIN'),
('CLIENTE'),
('VENDEDOR');

INSERT INTO usuarios (nombre, correo, password_hash, rol_id, activo) VALUES
('Administrador', 'admin@inventario.com', '$2a$10$Ygee6mij3LFhkZGRUqMcou1HlX0NLhb00jmCpKbBU9hVQhoXyX5Ty', 1, TRUE),
('Cliente Demo', 'cliente@inventario.com', '$2a$10$Ygee6mij3LFhkZGRUqMcou1HlX0NLhb00jmCpKbBU9hVQhoXyX5Ty', 2, TRUE),
('Vendedor Demo', 'vendedor@inventario.com', '$2a$10$Ygee6mij3LFhkZGRUqMcou1HlX0NLhb00jmCpKbBU9hVQhoXyX5Ty', 3, TRUE);

INSERT INTO categorias (nombre) VALUES
('Laptops'),
('Perifericos'),
('Audio'),
('Oficina');

INSERT INTO productos (nombre, descripcion, precio, stock, categoria_id, activo) VALUES
('Laptop Pro 14', 'Equipo portatil para trabajo intensivo', 4200.00, 10, 1, TRUE),
('Mouse Ergonomico', 'Mouse inalambrico con sensor de precision', 85.00, 50, 2, TRUE),
('Teclado Mecanico', 'Teclado con switches azules y luz blanca', 220.00, 30, 2, TRUE),
('Auriculares Studio', 'Auriculares cerrados para monitoreo', 350.00, 15, 3, TRUE),
('Silla Ejecutiva', 'Silla ergonomica para oficina', 650.00, 8, 4, TRUE);
