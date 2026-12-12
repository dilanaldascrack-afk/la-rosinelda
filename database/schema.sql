
-- =========================================
-- BASE DE DATOS: LA ROSINELDA
-- =========================================

-- 1. USUARIOS
CREATE TABLE IF NOT EXISTS usuarios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    correo TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    rol TEXT NOT NULL CHECK (rol IN ('admin', 'cajero')),
    activo INTEGER NOT NULL DEFAULT 1,
    creado_en TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2. CATEGORIAS
CREATE TABLE IF NOT EXISTS categorias (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL UNIQUE,
    descripcion TEXT,
    activo INTEGER NOT NULL DEFAULT 1
);

-- 3. PRODUCTOS
CREATE TABLE IF NOT EXISTS productos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    descripcion TEXT,
    precio_centavos INTEGER NOT NULL CHECK (precio_centavos >= 0),
    categoria_id INTEGER NOT NULL,
    imagen TEXT,
    activo INTEGER NOT NULL DEFAULT 1,
    creado_en TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);

CREATE INDEX IF NOT EXISTS idx_productos_categoria
ON productos(categoria_id);

CREATE INDEX IF NOT EXISTS idx_productos_activo
ON productos(activo);

-- 4. INSUMOS
CREATE TABLE IF NOT EXISTS insumos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL UNIQUE,
    unidad TEXT NOT NULL,
    activo INTEGER NOT NULL DEFAULT 1,
    creado_en TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 5. RECETAS
CREATE TABLE IF NOT EXISTS recetas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    producto_id INTEGER NOT NULL,
    insumo_id INTEGER NOT NULL,
    cantidad REAL NOT NULL CHECK (cantidad > 0),
    FOREIGN KEY (producto_id) REFERENCES productos(id),
    FOREIGN KEY (insumo_id) REFERENCES insumos(id),
    UNIQUE (producto_id, insumo_id)
);

-- 6. INVENTARIO
CREATE TABLE IF NOT EXISTS inventario (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    insumo_id INTEGER NOT NULL UNIQUE,
    cantidad_actual REAL NOT NULL DEFAULT 0 CHECK (cantidad_actual >= 0),
    cantidad_minima REAL NOT NULL DEFAULT 0 CHECK (cantidad_minima >= 0),
    actualizado_en TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (insumo_id) REFERENCES insumos(id)
);

-- 7. MOVIMIENTOS DE INVENTARIO
CREATE TABLE IF NOT EXISTS movimientos_inventario (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    insumo_id INTEGER NOT NULL,
    tipo TEXT NOT NULL CHECK (
        tipo IN ('entrada', 'salida', 'ajuste')
    ),
    cantidad REAL NOT NULL CHECK (cantidad > 0),
    motivo TEXT,
    creado_en TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (insumo_id) REFERENCES insumos(id)
);

CREATE INDEX IF NOT EXISTS idx_movimientos_insumo
ON movimientos_inventario(insumo_id);

-- =========================================
-- MODULO DE VENTAS
-- =========================================

-- 8. VENTAS
CREATE TABLE IF NOT EXISTS ventas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER NOT NULL,
    subtotal_centavos INTEGER NOT NULL DEFAULT 0,
    descuento_centavos INTEGER NOT NULL DEFAULT 0,
    iva_porcentaje INTEGER NOT NULL DEFAULT 1500,
    iva_centavos INTEGER NOT NULL DEFAULT 0,
    total_centavos INTEGER NOT NULL DEFAULT 0,
    estado TEXT NOT NULL DEFAULT 'completada'
        CHECK (estado IN ('completada', 'anulada')),
    motivo_anulacion TEXT,
    creado_en TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    CHECK (subtotal_centavos >= 0),
    CHECK (descuento_centavos >= 0),
    CHECK (iva_centavos >= 0),
    CHECK (total_centavos >= 0)
);

CREATE INDEX IF NOT EXISTS idx_ventas_usuario
ON ventas(usuario_id);

CREATE INDEX IF NOT EXISTS idx_ventas_fecha
ON ventas(creado_en);

-- =========================================
-- DETALLE DE VENTAS
-- =========================================

-- 9. DETALLE_VENTAS
CREATE TABLE IF NOT EXISTS detalle_ventas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    venta_id INTEGER NOT NULL,
    producto_id INTEGER NOT NULL,
    nombre_producto TEXT NOT NULL,
    cantidad INTEGER NOT NULL CHECK (cantidad > 0),
    precio_unitario_centavos INTEGER NOT NULL
        CHECK (precio_unitario_centavos >= 0),
    subtotal_centavos INTEGER NOT NULL
        CHECK (subtotal_centavos >= 0),
    FOREIGN KEY (venta_id) REFERENCES ventas(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

-- INDICE
CREATE INDEX IF NOT EXISTS idx_detalle_venta
ON detalle_ventas(venta_id);


-- =========================================
-- MODULO DE PAGOS
-- =========================================

-- 10. PAGOS
CREATE TABLE IF NOT EXISTS pagos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    venta_id INTEGER NOT NULL,
    metodo TEXT NOT NULL CHECK (
        metodo IN ('efectivo', 'tarjeta', 'transferencia')
    ),
    estado TEXT NOT NULL DEFAULT 'pendiente' CHECK (
        estado IN ('pendiente', 'aprobado', 'rechazado')
    ),
    monto_centavos INTEGER NOT NULL CHECK (monto_centavos > 0),
    cambio_centavos INTEGER NOT NULL DEFAULT 0
        CHECK (cambio_centavos >= 0),
    referencia TEXT,
    creado_en TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (venta_id) REFERENCES ventas(id)
);

-- INDICES
CREATE INDEX IF NOT EXISTS idx_pagos_venta
ON pagos(venta_id);

CREATE INDEX IF NOT EXISTS idx_pagos_estado
ON pagos(estado);


-- =========================================
-- MODULO DE FACTURACION
-- =========================================

-- 11. FACTURAS
CREATE TABLE IF NOT EXISTS facturas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    venta_id INTEGER NOT NULL UNIQUE,
    numero TEXT NOT NULL UNIQUE,
    nombre_cliente TEXT NOT NULL DEFAULT 'CONSUMIDOR FINAL',
    identificacion TEXT,
    estado TEXT NOT NULL DEFAULT 'activa'
        CHECK (estado IN ('activa', 'anulada')),
    motivo_anulacion TEXT,
    creado_en TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (venta_id) REFERENCES ventas(id)
);

-- INDICE
CREATE INDEX IF NOT EXISTS idx_facturas_fecha
ON facturas(creado_en);


-- =========================================
-- MODULO DE CONFIGURACION
-- =========================================

-- 12. CONFIGURACION
CREATE TABLE IF NOT EXISTS configuracion (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    clave TEXT NOT NULL UNIQUE,
    valor TEXT NOT NULL,
    descripcion TEXT,
    actualizado_en TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- VALOR INICIAL DEL IVA: 15%
INSERT OR IGNORE INTO configuracion (clave, valor, descripcion)
VALUES ('iva_porcentaje', '15', 'Porcentaje de IVA aplicado a las ventas');
