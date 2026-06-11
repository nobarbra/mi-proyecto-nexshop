USE nexshop;

-- 1: Se muestran todos los empleados del sistema con sus campos
SELECT * FROM Empleado;

-- 2: Se seleccionan solo nombre, apellidos y email de los clientes registrados
SELECT nombre, apellidos, email FROM Cliente;

-- 3: Se filtran los pedidos online cuyo estado es "pendiente"
SELECT id_pedido, id_cliente, fecha_pedido
FROM PedidoOnline
WHERE estado = 'pendiente';

-- 4: Se buscan productos cuyo nombre contenga "gaming"
SELECT p.id_producto, p.nombre, p.pvp_actual, s.nombre AS subcategoria
FROM Producto p
JOIN Subcategoria s ON p.id_subcategoria = s.id_subcategoria
WHERE p.nombre LIKE '%gaming%';

-- 5: Se obtienen clientes cuyo nombre empiece por "A"
SELECT c.id_cliente, c.nombre, c.apellidos,
       COUNT(p.id_pedido) AS total_pedidos
FROM Cliente c
LEFT JOIN PedidoOnline p ON c.id_cliente = p.id_cliente
WHERE c.nombre LIKE 'A%'
GROUP BY c.id_cliente, c.nombre, c.apellidos;

-- 6: Se muestran los pedidos realizados entre dos fechas
SELECT p.id_pedido, c.nombre, c.apellidos, p.fecha_pedido, p.estado
FROM PedidoOnline p
JOIN Cliente c ON p.id_cliente = c.id_cliente
WHERE p.fecha_pedido BETWEEN '2024-01-01' AND '2024-12-31'
ORDER BY p.fecha_pedido ASC;

-- 7: Se muestran productos cuyo PVP está entre 100€ y 500€
SELECT p.nombre AS producto, p.pvp_actual,
       s.nombre AS subcategoria, cat.nombre AS categoria
FROM Producto p
JOIN Subcategoria s ON p.id_subcategoria = s.id_subcategoria
JOIN Categoria cat  ON s.id_categoria    = cat.id_categoria
WHERE p.pvp_actual BETWEEN 100.00 AND 500.00
ORDER BY p.pvp_actual ASC;

-- 8: Se calcula el stock total por producto en todas las sedes, mostrando solo aquellos con stock superior a 10 unidades
SELECT p.id_producto, p.nombre,
       SUM(st.cantidad) AS stock_total_global
FROM Producto p
JOIN StockUbicacion st ON p.id_producto = st.id_producto
GROUP BY p.id_producto, p.nombre
HAVING SUM(st.cantidad) > 10
ORDER BY stock_total_global DESC;

-- 9: Se ordenan los pedidos del más antiguo al más reciente
SELECT p.id_pedido, c.nombre, c.apellidos, p.fecha_pedido, p.estado
FROM PedidoOnline p
JOIN Cliente c ON p.id_cliente = c.id_cliente
ORDER BY p.fecha_pedido ASC;

-- 10: Se listan los productos cuyo PVP supere la media del catálogo
SELECT nombre, pvp_actual
FROM Producto
WHERE pvp_actual > (SELECT AVG(pvp_actual) FROM Producto)
ORDER BY pvp_actual DESC;

-- 11a: Se ordenan los productos de mayor a menor precio
SELECT nombre, pvp_actual FROM Producto ORDER BY pvp_actual DESC;

-- 11b: Se ordenan los clientes alfabéticamente por apellidos y luego por nombre
SELECT nombre, apellidos, email FROM Cliente ORDER BY apellidos ASC, nombre ASC;

-- 12: Se actualiza el estado de un pedido a "confirmado"
UPDATE PedidoOnline SET estado = 'confirmado' WHERE id_pedido = 3;

-- 13: Se modifica el email de un empleado, identificado por su DNI
UPDATE Empleado
SET email_corporativo = 'nuevo.email@nexshop.es'
WHERE dni = '12345678A';

-- 14: Se crea una vista que calcule el saldo actual de puntos de cada cliente
CREATE OR REPLACE VIEW vista_saldo_puntos_cliente AS
SELECT
    c.id_cliente,
    c.nombre,
    c.apellidos,
    COALESCE(SUM(CASE WHEN mp.tipo = 'ganado'   THEN mp.puntos ELSE 0 END), 0) AS puntos_ganados,
    COALESCE(SUM(CASE WHEN mp.tipo = 'canjeado' THEN mp.puntos ELSE 0 END), 0) AS puntos_canjeados,
    COALESCE(SUM(CASE WHEN mp.tipo = 'ganado'   THEN mp.puntos
                      WHEN mp.tipo = 'canjeado' THEN -mp.puntos
                      ELSE 0 END), 0)                                           AS saldo_actual
FROM Cliente c
LEFT JOIN MovimientoPuntos mp ON c.id_cliente = mp.id_cliente
GROUP BY c.id_cliente, c.nombre, c.apellidos;

-- Y se consulta la vista recién creada para verificar el saldo de todos los clientes
SELECT * FROM vista_saldo_puntos_cliente ORDER BY saldo_actual DESC;

-- 15: Se muestran los clientes que han realizado al menos un pedido
FROM Cliente c
WHERE EXISTS (
    SELECT 1 FROM PedidoOnline p WHERE p.id_cliente = c.id_cliente
);

-- 16: Se muestran los productos cuyo PVP supera la media del catálogo
SELECT nombre, pvp_actual
FROM Producto
WHERE pvp_actual > (SELECT AVG(pvp_actual) FROM Producto)
ORDER BY pvp_actual DESC;

-- 17: Se obtienen los tres clientes con mayor gasto total en pedidos online
SELECT c.nombre, c.apellidos,
       SUM(lp.cantidad * lp.precio_unitario) AS gasto_total
FROM Cliente c
JOIN PedidoOnline p ON c.id_cliente = p.id_cliente
JOIN LineaPedido lp ON p.id_pedido  = lp.id_pedido
GROUP BY c.id_cliente, c.nombre, c.apellidos
ORDER BY gasto_total DESC
LIMIT 3;
