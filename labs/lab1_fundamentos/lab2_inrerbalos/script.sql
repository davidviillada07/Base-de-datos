CREATE TABLE IF NOT EXISTS PRODUCTOS (
    ID SERIAL PRIMARY KEY,
    SKU VARCHAR(50) UNIQUE;
    NOMBRE VARCHAR(100) NOT NULL,
    precio numeric(10, 2) check (precio >=0)
    
);

CREATE TABLE IF NOT EXISTS pedidos (
    id SERIAL PRIMARY KEY,
    cliente_id INT REFERENCES cliente(id),
    -- FK (REFERENCIA)
    fecha TIMESTAMP NOT NULL DEFAULT NOW(),
    total NUMERIC(10, 2) CHECK (total >=0)
);

INSERT INTO PRODUCTOS (sku, nombre, precio, stock) 
VALUES ('A-100', 'teclado', 120000.10);( 'B-200', 'mouse', 80000.50);
INSERT INTO pedidos (cliente_id, fecha, total)
VALUES (1, '2023-10-01 10:00:00', 250000.50);
