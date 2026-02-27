USE Inventario_Almacen;
-- 1) CATEGORIAS
INSERT INTO categorias (nombre, descripcion) VALUES
('Alimentos básicos', 'Productos de la canasta básica hondureña'),
('Bebidas',           'Bebidas alcohólicas y no alcohólicas'),
('Limpieza',          'Artículos de aseo del hogar y personal'),
('Electrónica',       'Dispositivos y accesorios electrónicos'),
('Papelería',         'Útiles escolares y de oficina');

-- 2) PROVEEDORES
INSERT INTO proveedores (nombre_razon, telefono, correo, direccion_ciudad) VALUES
('Distribuidora La Colonia S.A.', '+504 2234-5678', 'contacto@lacolonia.hn',     'Tegucigalpa, MDC'),
('Supermercados La Antorcha',     '+504 2501-1122', 'ventas@laantorcha.hn',      'San Pedro Sula, Cortés'),
('Alimentos Capiro S. de R.L.',   '+504 2239-4455', 'info@capiro.hn',            'Comayagua, Comayagua'),
('Lacthosa S.A.',                 '+504 2276-9000', 'servicio.cliente@lacthosa.hn','Tegucigalpa, MDC'),
('Distribuidora Eléctrica HN',    '+504 2556-7788', 'soporte@deh.hn',            'San Pedro Sula, Cortés');

-- 3) USUARIOS
INSERT INTO usuarios (nombre, correo, username, rol, estado) VALUES
('José Martínez',   'jose.martinez@tiendahn.com',   'jmartinez', 'Administrador', 'ACTIVO'),
('Ana López',       'ana.lopez@tiendahn.com',       'alopez',    'Vendedor',      'ACTIVO'),
('Kevin Rodríguez', 'kevin.rodriguez@tiendahn.com', 'krodriguez','Vendedor',      'ACTIVO'),
('María Rivera',    'maria.rivera@tiendahn.com',    'mrivera',   'Bodeguero',     'ACTIVO');

-- 4) PRODUCTOS 
INSERT INTO productos (
    nombre, descripcion, codigo_sku,
    precio_compra, precio_venta,
    stock_minimo, stock_actual,
    estado, id_categoria, id_proveedor_principal
) VALUES
-- Alimentos básicos
('Arroz blanco 1 kg',     'Arroz blanco 1 kg, marca nacional',          'HN-ALI-ARZ-001',  18.00, 25.00, 15, 80, 'ACTIVO',   1, 1),
('Frijol rojo 1 kg',      'Frijol rojo de seda 1 kg',                    'HN-ALI-FRJ-001',  30.00, 40.00, 20, 60, 'ACTIVO',   1, 3),
('Manteca vegetal 900 g', 'Manteca vegetal para cocina',                 'HN-ALI-MAN-900',  35.00, 48.00, 10, 35, 'ACTIVO',   1, 1),
('Harina de maíz 1 kg',   'Harina de maíz para tortillas',               'HN-ALI-HAR-001',  20.00, 28.00, 15, 50, 'ACTIVO',   1, 2),
('Café molido 500 g',     'Café molido hondureño 500 g',                 'HN-ALI-CAF-500',  55.00, 75.00, 10, 25, 'ACTIVO',   1, 3),

-- Bebidas
('Agua purificada 600 ml','Agua purificada embotellada 600 ml',         'HN-BEB-AGU-600',   8.00, 13.00, 30, 120,'ACTIVO',   2, 2),
('Refresco cola 500 ml',  'Refresco sabor cola 500 ml',                  'HN-BEB-REF-500',  12.00, 18.00, 25, 90, 'ACTIVO',   2, 2),
('Jugo naranja 1 L',      'Jugo de naranja pasteurizado 1 L',            'HN-BEB-JUG-1L',   22.00, 32.00, 15, 40, 'ACTIVO',   2, 4),

-- Limpieza
('Detergente en polvo 900 g', 'Detergente ropa 900 g',                   'HN-LIM-DET-900',  40.00, 58.00, 10, 30, 'ACTIVO',   3, 2),
('Cloro 1 L',             'Cloro desinfectante 1 L',                     'HN-LIM-CLR-1L',   18.00, 27.00, 10, 25, 'ACTIVO',   3, 2),
('Jabón en barra 200 g',  'Jabón para baño 200 g',                       'HN-LIM-JAB-200',  10.00, 16.00, 20, 60, 'ACTIVO',   3, 1),

-- Electrónica
('Teléfono celular básico','Teléfono celular de gama baja',              'HN-TEC-CEL-BSC', 900.00,1200.00, 3, 10, 'ACTIVO',   4, 5),
('Cargador universal',    'Cargador universal para celular',             'HN-TEC-CAR-UNI', 120.00,180.00, 5, 20, 'ACTIVO',   4, 5),
('Audífonos alámbricos',  'Audífonos alámbricos jack 3.5mm',             'HN-TEC-AUD-ALM',  70.00,110.00, 5, 25, 'ACTIVO',   4, 5),

-- Papelería
('Cuaderno universitario', 'Cuaderno 100 hojas, rayado',                 'HN-PAP-CUA-UNI',  25.00, 38.00, 15, 70, 'ACTIVO',   5, 2),
('Lápiz de grafito #2',   'Lápiz de grafito tradicional',                'HN-PAP-LAP-002',   4.00,  8.00, 40,150, 'ACTIVO',   5, 2),
('Bolígrafo azul',        'Bolígrafo punta fina azul',                   'HN-PAP-BOL-AZL',   5.00, 10.00, 40,160, 'ACTIVO',   5, 2);


INSERT INTO productos_proveedores (id_producto, id_proveedor, es_principal) VALUES
(1, 1, 1),  -- Arroz - La Colonia
(1, 2, 0),  -- Arroz - La Antorcha como alterno
(2, 3, 1),  -- Frijol - Capiro
(3, 1, 1),  -- Manteca - La Colonia
(6, 2, 1),  -- Agua purificada - La Antorcha
(10,2, 1),  -- Detergente - La Antorcha
(13,5, 1);  -- Teléfono básico - Distribuidora Eléctrica

-- 6) MOVIMIENTOS DE INVENTARIO 

INSERT INTO movimientos_inventario (
    id_producto, tipo_movimiento, cantidad,
    fecha_hora, observaciones, id_usuario
) VALUES
-- Entradas iniciales
(1,  'ENTRADA', 80, '2025-02-01 08:30:00', 'Compra a La Colonia, factura HN-1001', 1),
(2,  'ENTRADA', 60, '2025-02-01 08:40:00', 'Compra a Capiro, factura HN-1002',    1),
(3,  'ENTRADA', 35, '2025-02-01 08:50:00', 'Compra a La Colonia, factura HN-1003',1),
(4,  'ENTRADA', 50, '2025-02-01 09:00:00', 'Compra a La Antorcha, factura HN-1004',1),
(5,  'ENTRADA', 25, '2025-02-01 09:10:00', 'Compra a Capiro, factura HN-1005',   1),
(6,  'ENTRADA',120, '2025-02-01 09:20:00', 'Compra agua a La Antorcha',          1),
(7,  'ENTRADA', 90, '2025-02-01 09:30:00', 'Compra refrescos a La Antorcha',     1),
(8,  'ENTRADA', 40, '2025-02-01 09:40:00', 'Compra jugo a Lacthosa',             1),
(9,  'ENTRADA', 30, '2025-02-01 09:50:00', 'Compra detergente',                  1),
(10, 'ENTRADA', 25, '2025-02-01 10:00:00', 'Compra cloro',                       1),
(11, 'ENTRADA', 60, '2025-02-01 10:10:00', 'Compra jabón',                       1),
(12, 'ENTRADA', 10, '2025-02-01 10:20:00', 'Compra celulares básicos',           1),
(13, 'ENTRADA', 20, '2025-02-01 10:30:00', 'Compra cargadores',                  1),
(14, 'ENTRADA', 25, '2025-02-01 10:40:00', 'Compra audífonos',                   1),
(15, 'ENTRADA', 70, '2025-02-01 10:50:00', 'Compra cuadernos',                   1),
(16, 'ENTRADA',150, '2025-02-01 11:00:00', 'Compra lápices',                     1),
(17, 'ENTRADA',160, '2025-02-01 11:10:00', 'Compra bolígrafos',                  1),

-- Ventas (salidas) en tienda
(1,  'SALIDA', 10, '2025-02-02 09:15:00', 'Venta mostrador ticket SPS-001',  2),
(2,  'SALIDA',  8, '2025-02-02 09:20:00', 'Venta mostrador ticket SPS-002',  2),
(6,  'SALIDA', 20, '2025-02-02 10:00:00', 'Venta fin de semana Tegucigalpa', 3),
(7,  'SALIDA', 15, '2025-02-02 10:05:00', 'Venta fin de semana Tegucigalpa', 3),
(9,  'SALIDA',  5, '2025-02-02 11:30:00', 'Venta detergente',                2),
(12, 'SALIDA',  2, '2025-02-03 15:45:00', 'Venta celulares promoción Claro', 2),
(15, 'SALIDA', 12, '2025-02-03 16:00:00', 'Venta cuadernos regreso a clases',2),
(16, 'SALIDA', 30, '2025-02-03 16:10:00', 'Venta lápices regreso a clases',  2),
(17, 'SALIDA', 40, '2025-02-03 16:20:00', 'Venta bolígrafos regreso a clases',2),

-- Ajustes de inventario
(3, 'SALIDA', 3,  '2025-02-04 08:30:00', 'Ajuste por producto vencido',      4),
(10,'SALIDA', 2,  '2025-02-04 09:00:00', 'Ajuste por derrame de cloro',      4),
(6, 'ENTRADA', 5, '2025-02-04 17:00:00', 'Ajuste por conteo físico bodega',  4);
