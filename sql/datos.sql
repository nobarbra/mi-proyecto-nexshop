USE nexshop;

-- 1. Sedes
INSERT INTO Sede (nombre, tipo, ciudad, direccion) VALUES
('Almacén Central Valencia', 'almacen_central', 'Valencia',  'Polígono Industrial Nord, Calle Motores 12'),
('Tienda Valencia',          'tienda_fisica',   'Valencia',  'Calle Colón 45'),
('Tienda Madrid',            'tienda_fisica',   'Madrid',    'Gran Vía 88'),
('Tienda Barcelona',         'tienda_fisica',   'Barcelona', 'Passeig de Gràcia 102');

-- 2. Categorías
INSERT INTO Categoria (nombre) VALUES
('Informática'),
('Telefonía'),
('Periféricos');

-- 3. Subcategorías
INSERT INTO Subcategoria (nombre, id_categoria) VALUES
('Portátiles Gaming',   1),
('Portátiles Oficina',  1),
('Smartphones',         2),
('Tablets',             2),
('Teclados',            3),
('Ratones',             3);

-- 4. Empleados
INSERT INTO Empleado (nombre, apellidos, dni, email_corporativo, fecha_incorporacion, id_sede) VALUES
('David',   'Cano López',       '11111111A', 'd.cano@nexshop.es',      '2018-03-01', 1),
('Laura',   'Pons Martí',       '22222222B', 'l.pons@nexshop.es',      '2019-06-15', 1),
('Sergio',  'Blanco Ruiz',      '33333333C', 's.blanco@nexshop.es',    '2020-01-10', 1),
('Ana',     'Ferrer García',    '44444444D', 'a.ferrer@nexshop.es',    '2017-09-01', 1),
('Marta',   'Soler Vidal',      '55555555E', 'm.soler@nexshop.es',     '2021-04-20', 2),
('Jordi',   'Puig Esteve',      '66666666F', 'j.puig@nexshop.es',      '2021-07-05', 2),
('Carmen',  'Torres Díaz',      '77777777G', 'c.torres@nexshop.es',    '2022-02-14', 3),
('Pablo',   'Martínez Ros',     '88888888H', 'p.martinez@nexshop.es',  '2022-11-30', 4);

-- 5. Clientes
INSERT INTO Cliente (nombre, apellidos, email, contrasena_hash, fecha_nacimiento, fecha_registro) VALUES
('Alicia',    'Gómez Pérez',    'alicia.gomez@gmail.com',   'hash1', '1990-05-12', '2023-01-10 10:00:00'),
('Bruno',     'Navarro Sanz',   'bruno.navarro@gmail.com',  'hash2', '1985-08-23', '2023-03-22 11:30:00'),
('Clara',     'Ibáñez Mora',    'clara.ibanez@hotmail.com', 'hash3', '1995-12-01', '2023-05-05 09:15:00'),
('David',     'Ruiz Castro',    'david.ruiz@gmail.com',     'hash4', '1992-03-17', '2023-07-18 16:00:00'),
('Elena',     'Santos Vega',    'elena.santos@gmail.com',   'hash5', '1988-11-30', '2024-01-03 08:45:00'),
('Fernando',  'Lozano Gil',     'f.lozano@outlook.com',     'hash6', '1998-07-09', '2024-02-20 14:00:00');

-- 6. Direcciones de cliente
INSERT INTO DireccionCliente (id_cliente, tipo, calle, numero, piso, codigo_postal, ciudad, pais) VALUES
(1, 'domicilio', 'Calle Mayor',        '12', '3A', '46001', 'Valencia',  'España'),
(1, 'trabajo',   'Avenida del Puerto', '34', NULL, '46024', 'Valencia',  'España'),
(2, 'domicilio', 'Calle Alcalá',       '56', '1B', '28014', 'Madrid',    'España'),
(3, 'domicilio', 'Carrer de Balmes',   '78', '5C', '08007', 'Barcelona', 'España'),
(4, 'domicilio', 'Calle Gran Vía',     '10', NULL, '28013', 'Madrid',    'España'),
(5, 'domicilio', 'Calle Serrano',      '22', '2D', '28001', 'Madrid',    'España'),
(6, 'domicilio', 'Rambla Catalunya',   '55', NULL, '08007', 'Barcelona', 'España');

-- 7. Productos
INSERT INTO Producto (nombre, descripcion, pvp_actual, id_subcategoria) VALUES
('Laptop GX Pro 15',       'Portátil gaming 15" RTX 4060',       1299.99, 1),
('Laptop UltraSlim 14',    'Portátil oficina ultraligero 14"',     849.99, 2),
('Laptop WorkStation 16',  'Portátil oficina alto rendimiento',   1099.99, 2),
('Samsung Galaxy S24',     'Smartphone Android flagship',          999.99, 3),
('iPhone 15',              'Smartphone Apple 128GB',              1149.99, 3),
('iPad Air M2',            'Tablet Apple 11" WiFi',                749.99, 4),
('Tablet Galaxy Tab S9',   'Tablet Android 10.9" AMOLED',          649.99, 4),
('Teclado Mecánico RGB',   'Teclado mecánico switches azules',      129.99, 5),
('Teclado Inalámbrico Pro','Teclado inalámbrico Bluetooth',         79.99, 5),
('Ratón Gaming 16000 DPI', 'Ratón óptico gaming RGB',               69.99, 6);

-- 8. Histórico de precios
INSERT INTO HistoricoPrecioProducto (id_producto, pvp, fecha_desde, fecha_hasta) VALUES
(1, 1399.99, '2023-01-01 00:00:00', '2023-06-30 23:59:59'),
(1, 1299.99, '2023-07-01 00:00:00', NULL),
(4, 1099.99, '2023-01-01 00:00:00', '2023-11-30 23:59:59'),
(4,  999.99, '2023-12-01 00:00:00', NULL),
(8,  149.99, '2023-01-01 00:00:00', '2023-09-30 23:59:59'),
(8,  129.99, '2023-10-01 00:00:00', NULL);

-- 9. Promociones
INSERT INTO Promocion (id_producto, descuento_pct, fecha_inicio, fecha_fin) VALUES
(1,  10.00, '2024-11-25', '2024-11-30'),  -- Black Friday portátil gaming
(2,   5.00, '2024-06-01', '2024-06-30'),  -- Promo verano
(4,  15.00, '2024-11-25', '2024-11-30'),  -- Black Friday Samsung
(8,  20.00, '2024-12-20', '2024-12-31'),  -- Promo navidad teclado
(10,  8.00, '2024-09-15', '2024-09-30');  -- Promo septiembre ratón

-- 10. Proveedores
INSERT INTO Proveedor (nombre, cif, telefono, email, id_representante) VALUES
('TechDistrib S.L.',    'B12345678', '961234567', 'ventas@techdistrib.es',   1),
('GlobalTech Import',   'B87654321', '912345678', 'info@globaltech.com',     4),
('MobileSupply S.A.',   'A11223344', '932345678', 'pedidos@mobilesupply.es', 1);

-- 11. Histórico condiciones proveedor
INSERT INTO HistoricoCondicionProveedor (id_producto, id_proveedor, precio_coste, plazo_entrega_dias, fecha_desde, fecha_hasta) VALUES
(1,  1, 850.00,  7, '2023-01-01 00:00:00', '2023-12-31 23:59:59'),
(1,  1, 820.00,  5, '2024-01-01 00:00:00', NULL),
(2,  1, 550.00, 10, '2023-01-01 00:00:00', NULL),
(4,  3, 650.00,  3, '2023-01-01 00:00:00', NULL),
(5,  2, 780.00,  5, '2023-06-01 00:00:00', NULL),
(8,  1,  60.00, 14, '2023-01-01 00:00:00', NULL),
(10, 2,  30.00,  7, '2024-01-01 00:00:00', NULL);

-- 12. Stock por ubicación
INSERT INTO StockUbicacion (id_producto, id_sede, cantidad) VALUES
(1,  1, 25), (1,  2,  5), (1,  3,  3), (1,  4,  4),
(2,  1, 30), (2,  2,  8), (2,  3,  6), (2,  4,  5),
(3,  1, 15), (3,  2,  4), (3,  3,  3), (3,  4,  2),
(4,  1, 40), (4,  2, 10), (4,  3,  8), (4,  4,  7),
(5,  1, 20), (5,  2,  6), (5,  3,  5), (5,  4,  4),
(6,  1, 18), (6,  2,  4), (6,  3,  3), (6,  4,  3),
(7,  1, 22), (7,  2,  5), (7,  3,  4), (7,  4,  4),
(8,  1, 50), (8,  2, 12), (8,  3, 10), (8,  4,  8),
(9,  1, 45), (9,  2, 10), (9,  3,  9), (9,  4,  7),
(10, 1, 35), (10, 2,  8), (10, 3,  7), (10, 4,  6);

-- 13. Pedidos online
INSERT INTO PedidoOnline (id_cliente, id_direccion_entrega, fecha_pedido, estado, puntos_canjeados) VALUES
(1, 1, '2024-03-10 10:15:00', 'entregado',  0),
(2, 3, '2024-05-22 16:30:00', 'entregado',  500),
(3, 4, '2024-07-08 09:00:00', 'enviado',    0),
(1, 2, '2024-09-15 14:00:00', 'confirmado', 0),
(4, 5, '2024-11-28 11:45:00', 'pendiente',  200),
(5, 6, '2024-12-01 18:00:00', 'cancelado',  0);

-- 14. Líneas de pedido
INSERT INTO LineaPedido (id_pedido, id_producto, cantidad, precio_unitario, descuento_aplicado) VALUES
(1, 1,  1, 1299.99,  0.00),
(1, 8,  1,  129.99,  0.00),
(2, 4,  1,  999.99, 15.00),
(2, 10, 2,   69.99,  0.00),
(3, 5,  1, 1149.99,  0.00),
(3, 6,  1,  749.99,  0.00),
(4, 2,  1,  849.99,  5.00),
(5, 9,  1,   79.99,  0.00),
(5, 8,  1,  129.99, 20.00),
(6, 3,  1, 1099.99,  0.00);

-- 15. Envíos
INSERT INTO Envio (id_pedido, id_sede_origen, numero_seguimiento, transportista, fecha_estimada, fecha_entrega_real, estado) VALUES
(1, 1, 'GLS-001-2024', 'GLS',    '2024-03-13', '2024-03-12', 'entregado'),
(2, 1, 'SEUR-002-2024','SEUR',   '2024-05-25', '2024-05-24', 'entregado'),
(3, 3, 'MRW-003A-2024','MRW',    '2024-07-11', NULL,         'en_transito'),
(3, 1, 'MRW-003B-2024','MRW',    '2024-07-12', NULL,         'preparando'),
(4, 2, 'GLS-004-2024', 'GLS',    '2024-09-18', NULL,         'preparando'),
(5, 1, 'SEUR-005-2024','SEUR',   '2024-12-01', NULL,         'preparando');

-- 16. Ventas presenciales
INSERT INTO VentaPresencial (id_sede, id_empleado, id_cliente, fecha_venta) VALUES
(2, 5, 1,    '2024-02-14 11:00:00'),
(3, 7, 3,    '2024-04-20 16:30:00'),
(4, 8, NULL, '2024-06-05 12:15:00');  -- cliente sin cuenta

-- 17. Líneas de venta presencial
INSERT INTO LineaVentaPresencial (id_venta, id_producto, cantidad, precio_unitario) VALUES
(1, 9,  1,  79.99),
(1, 10, 2,  69.99),
(2, 7,  1, 649.99),
(3, 8,  1, 129.99),
(3, 10, 1,  69.99);

-- 18. Devoluciones presenciales
INSERT INTO DevolucionPresencial (id_venta, id_producto, cantidad, fecha_devolucion, motivo) VALUES
(1, 10, 1, '2024-02-18', 'Producto defectuoso'),
(2,  7, 1, '2024-04-25', 'No era lo que esperaba');

-- 19. Transferencias de stock
INSERT INTO TransferenciaStock (id_producto, id_sede_origen, id_sede_destino, cantidad, fecha, id_empleado_autoriza) VALUES
(1, 1, 3, 5, '2024-03-01 08:00:00', 1),
(4, 1, 4, 8, '2024-05-10 09:30:00', 1),
(8, 2, 3, 3, '2024-07-20 10:00:00', 1);

-- 20. Tickets de incidencia
INSERT INTO TicketIncidencia (id_cliente, id_pedido, id_agente, asunto, descripcion, estado, fecha_apertura, fecha_cierre, nota_resolucion) VALUES
(1, 1, 2, 'Retraso en entrega', 'El pedido lleva 5 días sin actualizar el seguimiento.',      'resuelto',   '2024-03-14 09:00:00', '2024-03-15 11:00:00', 'Se contactó con GLS. Paquete entregado al día siguiente.'),
(3, 3, 2, 'Producto dañado',    'El smartphone llegó con la pantalla rota.',                  'en_gestion', '2024-07-13 10:30:00', NULL,                  NULL),
(NULL, NULL, 2, 'Consulta general', 'Pregunta sobre política de devoluciones en tienda.',     'abierto',    '2024-08-01 15:00:00', NULL,                  NULL);

-- 21. Valoraciones
INSERT INTO Valoracion (id_cliente, id_producto, puntuacion, comentario, fecha, verificada) VALUES
(1, 1, 5, 'Increíble portátil, muy rápido para gaming.',           '2024-03-20 12:00:00', TRUE),
(1, 8, 4, 'Buen teclado, los switches son un poco ruidosos.',      '2024-03-20 12:10:00', TRUE),
(2, 4, 5, 'Samsung Galaxy perfecto, cámara espectacular.',         '2024-06-01 09:00:00', TRUE),
(3, 5, 3, 'El iPhone es bueno pero el precio es elevado.',         '2024-07-25 18:00:00', FALSE),
(4, 2, 4, 'Ligero y con buena autonomía, ideal para el trabajo.',  '2024-10-01 11:00:00', FALSE);

-- 22. Movimientos de puntos
INSERT INTO MovimientoPuntos (id_cliente, id_pedido, tipo, puntos, fecha, concepto) VALUES
(1, 1, 'ganado',   14299, '2024-03-10 10:15:00', 'Compra pedido #1'),
(2, 2, 'ganado',   13999, '2024-05-22 16:30:00', 'Compra pedido #2'),
(2, 2, 'canjeado',   500, '2024-05-22 16:30:00', 'Canje descuento pedido #2'),
(3, 3, 'ganado',   18999, '2024-07-08 09:00:00', 'Compra pedido #3'),
(4, 5, 'ganado',    2099, '2024-11-28 11:45:00', 'Compra pedido #5'),
(4, 5, 'canjeado',   200, '2024-11-28 11:45:00', 'Canje descuento pedido #5');
