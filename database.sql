CREATE DATABASE tienda_permatrago;
USE tienda_permatrago;

CREATE TABLE categorias (
  id_categoria INT PRIMARY KEY AUTO_INCREMENT, 
  nombre       VARCHAR(100) NOT NULL
);

CREATE TABLE subcategorias (
  id_subcategoria INT PRIMARY KEY AUTO_INCREMENT,
  nombre          VARCHAR(100) NOT NULL,
  id_categoria    INT NOT NULL,
  FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

CREATE TABLE proveedores (
  id_proveedor INT PRIMARY KEY AUTO_INCREMENT,
  nombre       VARCHAR(100) NOT NULL,
  nit          VARCHAR(20)  NOT NULL UNIQUE
);

CREATE TABLE productos (
  id_producto     INT PRIMARY KEY AUTO_INCREMENT,
  nombre          VARCHAR(100)   NOT NULL,
  precio          DECIMAL(10,2)  NOT NULL,
  fecha_registro  DATE           NOT NULL,
  id_subcategoria INT NOT NULL,
  id_proveedor    INT NOT NULL,
  FOREIGN KEY (id_subcategoria) REFERENCES subcategorias(id_subcategoria),
  FOREIGN KEY (id_proveedor)    REFERENCES proveedores(id_proveedor)
);

-- Clientes
CREATE TABLE clientes (
  id_cliente INT PRIMARY KEY AUTO_INCREMENT,
  nombre     VARCHAR(100) NOT NULL,
  email      VARCHAR(100)
);

-- Administradores
CREATE TABLE administradores (
  id_admin INT PRIMARY KEY AUTO_INCREMENT,
  nombre   VARCHAR(100) NOT NULL
);

-- Ventas
CREATE TABLE ventas (
  id_venta   INT PRIMARY KEY AUTO_INCREMENT,
  id_cliente INT  NOT NULL,
  id_admin   INT  NOT NULL,
  fecha      DATE NOT NULL,
  total      DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
  FOREIGN KEY (id_admin)   REFERENCES administradores(id_admin)
);

-- Detalle de ventas (productos por venta)
CREATE TABLE detalle_ventas (
  id_detalle     INT PRIMARY KEY AUTO_INCREMENT,
  id_venta       INT           NOT NULL,
  id_producto    INT           NOT NULL,
  cantidad       INT           NOT NULL,
  precio_unitario DECIMAL(10,2) NOT NULL,
  subtotal       DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (id_venta)    REFERENCES ventas(id_venta),
  FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

INSERT INTO categorias (nombre) VALUES
  ('Palacasa'),
  ('Descanso');

INSERT INTO subcategorias (nombre, id_categoria) VALUES
  ('Mipapa',     1),
  ('Mimama',      2),
  ('Mitio',2);

INSERT INTO proveedores (nombre, nit) VALUES
  ('Casercon.S.A.S', '900111222-1'),
  ('El SENA',       '900333444-2'),
  ('Bienestarina',         '900555666-3');

INSERT INTO productos (nombre, precio, fecha_registro, id_subcategoria, id_proveedor) VALUES
  ('Portatil Alma Marcela Goso',  150000, '2024-01-15', 1, 1),
  ('Mouse Rosa Melano',    89000, '2024-03-20', 2, 2),
  ('Grafica Estebanquito',       2500000, '2023-11-10', 3, 3);

INSERT INTO clientes (nombre, email) VALUES
  ('Esteban Cacota',  'elsuare@email.com'),
  ('Laura',   'casercon@email.com');

INSERT INTO administradores (nombre) VALUES
  ('Admin JulianRunDev'),
  ('Admin Sebacho');

INSERT INTO ventas (id_cliente, id_admin, fecha, total) VALUES
  (1, 1, '2025-04-10', 239000),
  (2, 2, '2026-05-22', 2500000);

INSERT INTO detalle_ventas (id_venta, id_producto, cantidad, precio_unitario, subtotal) VALUES
  (1, 1, 1, 150000, 150000),
  (1, 2, 1,  89000,  89000),
  (2, 3, 1, 2500000, 2500000);