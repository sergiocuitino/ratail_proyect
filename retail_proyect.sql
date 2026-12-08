-- PROYECTO: Base de Datos Retail (retail_project)
-- DESCRIPCIÓN: Creación de estructura (DDL), carga inicial en transacción,
--              actualización masiva por categoría y eliminación controlada.

-- Nota: Ejecutar primero esta línea por separado y luego conectarse a 'retail_project'
-- CREATE DATABASE retail_project;

-- 1. CREACIÓN DE TABLAS (DDL) CON RESTRICCIONES

CREATE TABLE clientes (
    cliente_id       SERIAL PRIMARY KEY,
    nombre_cliente   VARCHAR(50)  NOT NULL,
    mail_cliente   VARCHAR(100)  UNIQUE NOT NULL,
	edad_cliente   INTEGER  NOT NULL CHECK (edad_cliente >= 18)
	);

CREATE TABLE productos (
    producto_id     SERIAL PRIMARY KEY,
    nombre_producto VARCHAR(100)  NOT NULL,
    categoria       VARCHAR(50)   NOT NULL,
    precio_producto DECIMAL(10,2) NOT NULL CHECK (precio_producto > 0),
    stock_producto  INTEGER       NOT NULL CHECK (stock_producto >= 0)
);

CREATE TABLE ventas (
    pedido_id   SERIAL PRIMARY KEY,
    cliente_id  INT           NOT NULL,
    producto_id INT           NOT NULL,
	cantidad     INT          NOT NULL CHECK (cantidad > 0),
    fecha_pedido TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
	CONSTRAINT fk_cliente
    FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id),
    CONSTRAINT fk_producto
    FOREIGN KEY (producto_id) REFERENCES productos(producto_id)
	);


-- 2. CARGA INICIAL DE DATOS EN TRANSACCIÓN EXPLÍCITA (DML)

BEGIN;

INSERT INTO clientes (nombre_cliente, mail_cliente, edad_cliente) VALUES
('Juan Perez','juan_perez@gmail.com',20),
('Jorge Alvarez','jorge_alvarez@gmail.com',32),
('Cristina Lopez','cristina_lopez@gmail.com',43),
('Romina Zapatero','romina_zapatero@gmail.com',30),
('Julián Rodriguez','julian_rodriguez@gmail.com',22);

INSERT INTO productos (nombre_producto, categoria, precio_producto, stock_producto) VALUES
('Teclado', 'Periféricos', 30000, 10),
('Mouse', 'Periféricos', 15000, 15),
('Disco Duro', 'Almacenamiento', 200000, 5),
('Monitor', 'Pantallas', 300000, 10),
('Gabinete', 'Hardware', 100000, 8);

INSERT INTO ventas (cliente_id, producto_id, cantidad) VALUES
(1,5,1),
(2,4,1),
(3,3,1),
(4,2,1),
(5,1,1);

COMMIT;

-- 3. MANIPULACIÓN DE DATOS (UPDATE POR CATEGORÍA Y DELETE DE VENTA POR ID)

-- Aumento del 10% en el precio de todos los productos de la categoría 'Periféricos'

UPDATE productos
SET precio_producto = precio_producto * 1.10
WHERE categoria = 'Periféricos';

-- Inserción de una venta de prueba (pedido_id = 6) y posterior eliminación por ID

INSERT INTO ventas (cliente_id, producto_id, cantidad)
VALUES (1, 2, 1);

DELETE FROM ventas
WHERE pedido_id = 6;


