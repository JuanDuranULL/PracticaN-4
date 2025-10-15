-- Creación de Tablas --

CREATE TABLE Vivero (
	id_vivero SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    latitud DECIMAL(9,6) NOT NULL, -- Definir la Biblioteca para Este Tipo --
    longitud DECIMAL(9,6) NOT NULL -- Definir la Biblioteca para Este Tipo --
);

CREATE TABLE Zona (
    id_zona SERIAL PRIMARY KEY,
    id_vivero INT NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    latitud DECIMAL(9,6) NOT NULL,
    longitud DECIMAL(9,6) NOT NULL,
	
    CONSTRAINT fk_zona_vivero FOREIGN KEY (id_vivero)
        REFERENCES Vivero (id_vivero)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT uq_zona_vivero UNIQUE(id_vivero, nombre)
);

CREATE TABLE Producto (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    precio_unitario DECIMAL(10,2) NOT NULL CHECK (precio_unitario >= 0),
	
    CONSTRAINT uq_producto_nombre UNIQUE(nombre)
);

CREATE TABLE Stock (
    id_zona INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad >= 0),
    PRIMARY KEY (id_zona, id_producto),
	
    CONSTRAINT fk_stock_zona FOREIGN KEY (id_zona)
        REFERENCES Zona (id_zona)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_stock_producto FOREIGN KEY (id_producto)
        REFERENCES Producto (id_producto)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Empleado (
    id_empleado SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    dni VARCHAR(15) NOT NULL UNIQUE,
    fecha_contratacion DATE NOT NULL
);

CREATE TABLE Historial_Empleo (
    id_historial SERIAL PRIMARY KEY,
    id_empleado INT NOT NULL,
    id_vivero INT NOT NULL,
    id_zona INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE,
	
    CONSTRAINT fk_historial_empleado FOREIGN KEY (id_empleado)
        REFERENCES Empleado (id_empleado)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_historial_vivero FOREIGN KEY (id_vivero)
        REFERENCES Vivero (id_vivero)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_historial_zona FOREIGN KEY (id_zona)
        REFERENCES Zona (id_zona)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT chk_fechas CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio)
);

CREATE TABLE Cliente (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telefono VARCHAR(20)
);

CREATE TABLE Cliente_Plus (
    id_cliente INT PRIMARY KEY,
    fecha_ingreso DATE NOT NULL,
    bonificacion_mensual DECIMAL(10,2) DEFAULT 0 CHECK (bonificacion_mensual >= 0),
	
    CONSTRAINT fk_cliente_plus FOREIGN KEY (id_cliente)
        REFERENCES Cliente (id_cliente)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Pedido (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_empleado INT NOT NULL,
    fecha_pedido DATE NOT NULL,
    total DECIMAL(10,2) NOT NULL CHECK (total >= 0),
	
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (id_cliente)
        REFERENCES Cliente_Plus (id_cliente)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_pedido_empleado FOREIGN KEY (id_empleado)
        REFERENCES Empleado (id_empleado)
        ON UPDATE CASCADE ON DELETE SET NULL
);

CREATE TABLE Detalle_Pedido (
    id_pedido INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    precio_unitario DECIMAL(10,2) NOT NULL CHECK (precio_unitario >= 0),
	
    PRIMARY KEY (id_pedido, id_producto),
    CONSTRAINT fk_detalle_pedido FOREIGN KEY (id_pedido)
        REFERENCES Pedido (id_pedido)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_detalle_producto FOREIGN KEY (id_producto)
        REFERENCES Producto (id_producto)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Llenado de Tablas --

INSERT INTO Vivero (nombre, latitud, longitud) VALUES
('Vivero Central', 28.4682, -16.2546),
('Vivero Norte', 28.5792, -16.3225),
('Vivero Sur', 28.0156, -16.5531);

INSERT INTO Zona (id_vivero, nombre, latitud, longitud) VALUES
(1, 'Zona Exterior', 28.4683, -16.2547),
(1, 'Almacén Principal', 28.4684, -16.2548),
(2, 'Zona Árboles', 28.5793, -16.3226),
(2, 'Zona Flores', 28.5794, -16.3227),
(3, 'Invernadero', 28.0157, -16.5532),
(3, 'Exteriores', 28.0158, -16.5533);

INSERT INTO Producto (nombre, descripcion, precio_unitario) VALUES
('Ficus Benjamina', 'Planta ornamental de interior', 25.50),
('Rosal', 'Planta con flor, variedad roja', 15.00),
('Maceta Cerámica', 'Maceta decorativa de cerámica blanca', 8.75),
('Abono Universal', 'Saco de 20kg de abono', 12.00),
('Pino Canario', 'Árbol ornamental típico de Canarias', 30.00);

INSERT INTO Stock (id_zona, id_producto, cantidad) VALUES
(1, 1, 20),
(1, 2, 35),
(2, 3, 100),
(3, 5, 15),
(4, 2, 40),
(5, 4, 25),
(6, 1, 10);

INSERT INTO Empleado (nombre, apellido, dni, fecha_contratacion) VALUES
('Carlos', 'González', '12345678A', '2020-05-10'),
('Ana', 'Martínez', '87654321B', '2021-02-15'),
('Luis', 'Pérez', '11223344C', '2019-08-01'),
('Marta', 'López', '55667788D', '2022-01-20');

INSERT INTO Historial_Empleo (id_empleado, id_vivero, id_zona, fecha_inicio, fecha_fin) VALUES
(1, 1, 1, '2021-01-01', NULL),
(2, 2, 3, '2021-06-01', '2023-12-31'),
(3, 3, 5, '2020-03-15', NULL),
(4, 1, 2, '2022-01-20', NULL);

INSERT INTO Cliente (nombre, apellido, email, telefono) VALUES
('María', 'Suárez', 'maria.suarez@example.com', '600111222'),
('Pedro', 'Alonso', 'pedro.alonso@example.com', '600333444'),
('Lucía', 'Méndez', 'lucia.mendez@example.com', '600555666'),
('Jorge', 'Acosta', 'jorge.acosta@example.com', '600777888');

INSERT INTO Cliente_Plus (id_cliente, fecha_ingreso, bonificacion_mensual) VALUES
(1, '2022-02-15', 10.00),
(2, '2021-09-10', 15.50),
(3, '2023-01-05', 5.00);

INSERT INTO Pedido (id_cliente, id_empleado, fecha_pedido, total) VALUES
(1, 1, '2023-06-15', 65.50),
(2, 3, '2023-07-10', 30.00),
(3, 4, '2023-08-25', 50.75);

INSERT INTO Detalle_Pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 25.50),
(1, 3, 2, 8.75),
(1, 4, 1, 12.00),
(2, 2, 2, 15.00),
(3, 5, 1, 30.00),
(3, 3, 2, 8.75);

-- Consultas Sobre las Tablas --

SELECT * FROM Detalle_Pedido;

SELECT p.nombre AS producto, s.cantidad, z.nombre AS zona, v.nombre AS vivero
FROM Stock s
JOIN Producto p ON s.id_producto = p.id_producto
JOIN Zona z ON s.id_zona = z.id_zona
JOIN Vivero v ON z.id_vivero = v.id_vivero
ORDER BY v.nombre, z.nombre;

SELECT p.id_pedido, c.nombre || ' ' || c.apellido AS cliente, 
       e.nombre || ' ' || e.apellido AS empleado, 
       p.fecha_pedido, p.total
FROM Pedido p
JOIN Cliente c ON p.id_cliente = c.id_cliente
JOIN Empleado e ON p.id_empleado = e.id_empleado
ORDER BY p.fecha_pedido DESC;

SELECT c.nombre, c.apellido, cp.bonificacion_mensual
FROM Cliente_Plus cp
JOIN Cliente c ON cp.id_cliente = c.id_cliente
WHERE cp.bonificacion_mensual > 10;

SELECT c.nombre, c.apellido, COUNT(p.id_pedido) AS num_pedidos, SUM(p.total) AS total_gastado
FROM Pedido p
JOIN Cliente c ON p.id_cliente = c.id_cliente
GROUP BY c.nombre, c.apellido
ORDER BY total_gastado DESC;

SELECT e.nombre, e.apellido, COUNT(p.id_pedido) AS pedidos_gestionados, SUM(p.total) AS total_vendido
FROM Pedido p
JOIN Empleado e ON p.id_empleado = e.id_empleado
GROUP BY e.nombre, e.apellido
ORDER BY total_vendido DESC;

SELECT p.id_pedido, COUNT(dp.id_producto) AS num_productos
FROM Pedido p
JOIN Detalle_Pedido dp ON p.id_pedido = dp.id_pedido
GROUP BY p.id_pedido
HAVING COUNT(dp.id_producto) > 2;

SELECT c.id_cliente, c.nombre, c.apellido
FROM Cliente c
LEFT JOIN Cliente_Plus cp ON c.id_cliente = cp.id_cliente
WHERE cp.id_cliente IS NULL;

-- Delete Examples --

SELECT * FROM Producto WHERE nombre = 'Abono Universal';

DELETE FROM Producto
WHERE nombre = 'Abono Universal';

SELECT * FROM Pedido WHERE id_pedido = 1;
SELECT * FROM Detalle_Pedido WHERE id_pedido = 1;

DELETE FROM Detalle_Pedido
WHERE id_pedido = 1;

DELETE FROM Pedido
WHERE id_pedido = 1;

SELECT * FROM Cliente WHERE nombre = 'María';

SELECT p.id_pedido FROM Pedido p
WHERE p.id_cliente = 1;

DELETE FROM Detalle_Pedido
WHERE id_pedido IN (SELECT id_pedido FROM Pedido WHERE id_cliente = 1);

DELETE FROM Pedido
WHERE id_cliente = 1;

DELETE FROM Cliente_Plus
WHERE id_cliente = 1;

DELETE FROM Cliente
WHERE id_cliente = 1;

SELECT * FROM Empleado WHERE nombre = 'Carlos' AND apellido = 'González';

SELECT * FROM Pedido WHERE id_empleado = 1;

DELETE FROM Detalle_Pedido
WHERE id_pedido IN (SELECT id_pedido FROM Pedido WHERE id_empleado = 1);

DELETE FROM Pedido
WHERE id_empleado = 1;

DELETE FROM Historial_Empleo
WHERE id_empleado = 1;

DELETE FROM Empleado
WHERE id_empleado = 1;

SELECT p.id_producto, p.nombre, SUM(s.cantidad) AS total_stock
FROM Producto p
JOIN Stock s ON p.id_producto = s.id_producto
GROUP BY p.id_producto, p.nombre
HAVING SUM(s.cantidad) < 10;

DELETE FROM Producto
WHERE id_producto IN (
    SELECT p.id_producto
    FROM Producto p
    JOIN Stock s ON p.id_producto = s.id_producto
    GROUP BY p.id_producto
    HAVING SUM(s.cantidad) < 10
);

DELETE FROM Stock;

TRUNCATE TABLE Stock RESTART IDENTITY CASCADE;