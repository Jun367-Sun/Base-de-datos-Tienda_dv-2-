
-- =====================================================
-- PRACTICA FINAL - BASE DE DATOS tienda_dv
-- =====================================================

CREATE DATABASE IF NOT EXISTS tienda_dv
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE tienda_dv;

-- ELIMINAR TABLAS SI YA EXISTEN
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS detalles_pedido;
DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;

SET FOREIGN_KEY_CHECKS = 1;

-- =====================================================
-- 1. TABLA CLIENTES
-- =====================================================

CREATE TABLE clientes (
    id_cliente VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(20)
) ENGINE=InnoDB;

-- =====================================================
-- 2. TABLA PRODUCTOS
-- =====================================================

CREATE TABLE productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    CHECK (precio >= 0),
    CHECK (stock >= 0)
) ENGINE=InnoDB;

-- =====================================================
-- 3. TABLA PEDIDOS
-- =====================================================

CREATE TABLE pedidos (
    id_pedido VARCHAR(12) PRIMARY KEY,
    id_cliente VARCHAR(10) NOT NULL,
    fecha DATE NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'Pendiente',

    FOREIGN KEY (id_cliente)
    REFERENCES clientes(id_cliente)
) ENGINE=InnoDB;

-- =====================================================
-- 4. TABLA DETALLES_PEDIDO
-- =====================================================

CREATE TABLE detalles_pedido (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido VARCHAR(12) NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,

    CHECK (cantidad > 0),
    CHECK (precio_unitario >= 0),

    FOREIGN KEY (id_pedido)
    REFERENCES pedidos(id_pedido),

    FOREIGN KEY (id_producto)
    REFERENCES productos(id_producto)
) ENGINE=InnoDB;

-- =====================================================
-- INSERTAR 15 CLIENTES
-- =====================================================

INSERT INTO clientes VALUES
('CLI-101','Andres','Vargas','andres@mail.com','809-555-1001'),
('CLI-102','Beatriz','Rojas','beatriz@mail.com','809-555-1002'),
('CLI-103','Camila','Pena','camila@mail.com','809-555-1003'),
('CLI-104','Dario','Molina','dario@mail.com','809-555-1004'),
('CLI-105','Elena','Suarez','elena@mail.com','809-555-1005'),
('CLI-106','Fabian','Gil','fabian@mail.com','809-555-1006'),
('CLI-107','Gabriela','Leon','gabriela@mail.com','809-555-1007'),
('CLI-108','Hector','Navas','hector@mail.com','809-555-1008'),
('CLI-109','Ines','Cabrera','ines@mail.com','809-555-1009'),
('CLI-110','Joaquin','Sosa','joaquin@mail.com','809-555-1010'),
('CLI-111','Karina','Acosta','karina@mail.com','809-555-1011'),
('CLI-112','Leonardo','Mejia','leonardo@mail.com','809-555-1012'),
('CLI-113','Monica','Paredes','monica@mail.com','809-555-1013'),
('CLI-114','Nicolas','Reyes','nicolas@mail.com','809-555-1014'),
('CLI-115','Javier','Castro','javier@mail.com','809-555-1015');

-- =====================================================
-- INSERTAR 15 PRODUCTOS
-- =====================================================

INSERT INTO productos (nombre_producto, precio, stock) VALUES
('Laptop Acer',720.00,12),
('Mouse Gamer',28.50,40),
('Teclado USB',22.00,35),
('Monitor LED',195.00,15),
('Auriculares',48.00,25),
('Impresora Laser',165.00,10),
('Disco Externo',89.00,18),
('Memoria USB 32GB',11.00,60),
('Camara Web',39.00,20),
('Tablet Digital',245.00,9),
('Cargador USB-C',19.50,45),
('Router de Red',68.00,14),
('Bocina Portatil',57.00,22),
('Reloj Inteligente',135.00,11),
('Cable de Red',7.50,80);

-- =====================================================
-- INSERTAR 15 PEDIDOS
-- =====================================================

INSERT INTO pedidos VALUES
('2026-0021','CLI-101','2026-02-01','Entregado'),
('2026-0022','CLI-102','2026-02-03','Entregado'),
('2026-0023','CLI-103','2026-02-05','Pendiente'),
('2026-0024','CLI-104','2026-02-07','Enviado'),
('2026-0025','CLI-105','2026-02-09','Entregado'),
('2026-0026','CLI-106','2026-02-11','Pendiente'),
('2026-0027','CLI-107','2026-02-13','Entregado'),
('2026-0028','CLI-108','2026-02-15','Enviado'),
('2026-0029','CLI-109','2026-02-17','Entregado'),
('2026-0030','CLI-110','2026-02-19','Pendiente'),
('2026-0031','CLI-111','2026-02-21','Entregado'),
('2026-0032','CLI-112','2026-02-23','Enviado'),
('2026-0033','CLI-113','2026-02-25','Entregado'),
('2026-0034','CLI-101','2026-02-27','Entregado'),
('2026-0035','CLI-115','2026-03-01','Pendiente');

-- =====================================================
-- INSERTAR 15 DETALLES DE PEDIDOS
-- =====================================================

INSERT INTO detalles_pedido
(id_pedido,id_producto,cantidad,precio_unitario)
VALUES
('2026-0021',1,1,720.00),
('2026-0021',2,2,28.50),
('2026-0022',3,1,22.00),
('2026-0023',4,1,195.00),
('2026-0024',5,2,48.00),
('2026-0025',6,1,165.00),
('2026-0026',7,1,89.00),
('2026-0027',8,3,11.00),
('2026-0028',9,1,39.00),
('2026-0029',10,1,245.00),
('2026-0030',11,2,19.50),
('2026-0031',12,1,68.00),
('2026-0032',13,2,57.00),
('2026-0033',14,1,135.00),
('2026-0034',15,4,7.50);

