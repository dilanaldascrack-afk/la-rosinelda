
-- =========================================
-- DATOS INICIALES: LA ROSINELDA
-- =========================================

-- 1. CATEGORIAS
INSERT OR IGNORE INTO categorias (nombre, descripcion)
VALUES
    ('Sabores', 'Sabores de helados disponibles'),
    ('Conos', 'Helados servidos en conos'),
    ('Copas', 'Copas y postres de helado'),
    ('Toppings', 'Adicionales y acompañamientos'),
    ('Bebidas', 'Bebidas frías y calientes');
-- 2. CATEGORIAS ADICIONALES
INSERT OR IGNORE INTO categorias (nombre, descripcion)
VALUES
    ('Postres', 'Postres y preparaciones dulces'),
    ('Snacks', 'Sanduches y alimentos ligeros'),
    ('Desayunos', 'Opciones de desayuno');


-- =========================================
-- 3. PRODUCTOS INICIALES
-- PRECIOS PROVISIONALES EN CENTAVOS
-- =========================================

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Copa Rosinelda', 'Copa especial de la casa', 450, id, '/imagenes/01copa-roisnelda.jpg'
FROM categorias WHERE nombre = 'Copas'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Copa Rosinelda');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Copa Tropical', 'Copa de helado tropical', 375, id, '/imagenes/02copa-tropical.jpg'
FROM categorias WHERE nombre = 'Copas'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Copa Tropical');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Copa Amor', 'Copa especial de helado', 350, id, '/imagenes/03copa-amor.jpg'
FROM categorias WHERE nombre = 'Copas'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Copa Amor');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Copa Mix', 'Copa combinada de sabores', 400, id, '/imagenes/04copa-mix.jpg'
FROM categorias WHERE nombre = 'Copas'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Copa Mix');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Copa Payaso', 'Copa divertida de helado', 300, id, '/imagenes/05copa-payaso.jpg'
FROM categorias WHERE nombre = 'Copas'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Copa Payaso');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Banana Split', 'Postre de helado con banana', 450, id, '/imagenes/06banana-split.jpg'
FROM categorias WHERE nombre = 'Postres'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Banana Split');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Fresas con Crema', 'Fresas acompañadas de crema', 300, id, '/imagenes/07fresas-con-crema.jpg'
FROM categorias WHERE nombre = 'Postres'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Fresas con Crema');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Duraznos con Crema', 'Duraznos acompañados de crema', 300, id, '/imagenes/08duraznos-con-crema.jpg'
FROM categorias WHERE nombre = 'Postres'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Duraznos con Crema');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Ensalada de Frutas', 'Mezcla de frutas frescas', 350, id, '/imagenes/09ensalada-de-frutas.jpg'
FROM categorias WHERE nombre = 'Postres'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Ensalada de Frutas');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Copa Frisky', 'Copa especial de helado', 400, id, '/imagenes/10copa-frisky.jpg'
FROM categorias WHERE nombre = 'Copas'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Copa Frisky');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Frozen de Sabores', 'Bebida frozen de sabores', 200, id, '/imagenes/11frozen-de-sabores.jpg'
FROM categorias WHERE nombre = 'Bebidas'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Frozen de Sabores');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Granizado de Sabores', 'Granizado de diferentes sabores', 200, id, '/imagenes/12Granizados-de-Sabores.jpg'
FROM categorias WHERE nombre = 'Bebidas'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Granizado de Sabores');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Granizado Natural', 'Granizado natural', 175, id, '/imagenes/13Granizado-Natural.jpg'
FROM categorias WHERE nombre = 'Bebidas'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Granizado Natural');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Helado de Palo', 'Helado servido en paleta', 100, id, '/imagenes/14Helados-de-palo.jpg'
FROM categorias WHERE nombre = 'Sabores'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Helado de Palo');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Sánduches', 'Sánduches preparados', 250, id, '/imagenes/15Sanduches.jpg'
FROM categorias WHERE nombre = 'Snacks'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Sánduches');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Crepes', 'Crepes dulces', 350, id, '/imagenes/16Crepes.jpg'
FROM categorias WHERE nombre = 'Postres'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Crepes');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Waffles', 'Waffles dulces', 375, id, '/imagenes/17Waffles.jpg'
FROM categorias WHERE nombre = 'Postres'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Waffles');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Desayuno', 'Desayuno preparado', 450, id, '/imagenes/18Desayuno.jpg'
FROM categorias WHERE nombre = 'Desayunos'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Desayuno');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Affogato', 'Helado acompañado de café', 275, id, '/imagenes/19Afogato.jpg'
FROM categorias WHERE nombre = 'Bebidas'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Affogato');

INSERT INTO productos (nombre, descripcion, precio_centavos, categoria_id, imagen)
SELECT 'Latte Frío', 'Bebida de café fría', 250, id, '/imagenes/20Late-Frio.jpg'
FROM categorias WHERE nombre = 'Bebidas'
AND NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Latte Frío');

-- =========================================
-- 4. INSUMOS INICIALES
-- =========================================

INSERT OR IGNORE INTO insumos (nombre, unidad)
VALUES
    ('Helado', 'litros'),
    ('Leche', 'litros'),
    ('Crema de leche', 'litros'),
    ('Fresas', 'kilogramos'),
    ('Duraznos', 'kilogramos'),
    ('Bananas', 'kilogramos'),
    ('Piña', 'kilogramos'),
    ('Papaya', 'kilogramos'),
    ('Manzanas', 'kilogramos'),
    ('Uvas', 'kilogramos'),
    ('Chocolate', 'kilogramos'),
    ('Galletas', 'paquetes'),
    ('Barquillos', 'unidades'),
    ('Azúcar', 'kilogramos'),
    ('Café', 'kilogramos'),
    ('Harina', 'kilogramos'),
    ('Huevos', 'unidades'),
    ('Jamón', 'kilogramos'),
    ('Queso', 'kilogramos'),
    ('Pan', 'unidades'),
    ('Granola', 'kilogramos'),
    ('Vasos', 'unidades'),
    ('Cucharas', 'unidades');

    -- =========================================
-- 5. INVENTARIO INICIAL
-- =========================================

INSERT OR IGNORE INTO inventario
    (insumo_id, cantidad_actual, cantidad_minima)

SELECT id,
    CASE nombre
        WHEN 'Helado' THEN 20
        WHEN 'Leche' THEN 15
        WHEN 'Crema de leche' THEN 10
        WHEN 'Fresas' THEN 8
        WHEN 'Duraznos' THEN 8
        WHEN 'Bananas' THEN 10
        WHEN 'Piña' THEN 8
        WHEN 'Papaya' THEN 8
        WHEN 'Manzanas' THEN 8
        WHEN 'Uvas' THEN 5
        WHEN 'Chocolate' THEN 5
        WHEN 'Galletas' THEN 30
        WHEN 'Barquillos' THEN 100
        WHEN 'Azúcar' THEN 10
        WHEN 'Café' THEN 3
        WHEN 'Harina' THEN 10
        WHEN 'Huevos' THEN 60
        WHEN 'Jamón' THEN 5
        WHEN 'Queso' THEN 5
        WHEN 'Pan' THEN 50
        WHEN 'Granola' THEN 5
        WHEN 'Vasos' THEN 100
        WHEN 'Cucharas' THEN 100
    END,
    CASE nombre
        WHEN 'Helado' THEN 5
        WHEN 'Leche' THEN 3
        WHEN 'Crema de leche' THEN 2
        WHEN 'Fresas' THEN 2
        WHEN 'Duraznos' THEN 2
        WHEN 'Bananas' THEN 2
        WHEN 'Piña' THEN 2
        WHEN 'Papaya' THEN 2
        WHEN 'Manzanas' THEN 2
        WHEN 'Uvas' THEN 1
        WHEN 'Chocolate' THEN 1
        WHEN 'Galletas' THEN 10
        WHEN 'Barquillos' THEN 20
        WHEN 'Azúcar' THEN 2
        WHEN 'Café' THEN 1
        WHEN 'Harina' THEN 2
        WHEN 'Huevos' THEN 12
        WHEN 'Jamón' THEN 1
        WHEN 'Queso' THEN 1
        WHEN 'Pan' THEN 10
        WHEN 'Granola' THEN 1
        WHEN 'Vasos' THEN 20
        WHEN 'Cucharas' THEN 20
    END
FROM insumos;

-- =========================================
-- 6. RECETAS INICIALES
-- =========================================

-- COPA ROSINELDA
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.20 FROM productos p, insumos i
WHERE p.nombre = 'Copa Rosinelda' AND i.nombre = 'Helado';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.05 FROM productos p, insumos i
WHERE p.nombre = 'Copa Rosinelda' AND i.nombre = 'Crema de leche';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.05 FROM productos p, insumos i
WHERE p.nombre = 'Copa Rosinelda' AND i.nombre = 'Fresas';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.02 FROM productos p, insumos i
WHERE p.nombre = 'Copa Rosinelda' AND i.nombre = 'Chocolate';

-- COPA TROPICAL
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.20 FROM productos p, insumos i
WHERE p.nombre = 'Copa Tropical' AND i.nombre = 'Helado';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.05 FROM productos p, insumos i
WHERE p.nombre = 'Copa Tropical' AND i.nombre = 'Piña';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.05 FROM productos p, insumos i
WHERE p.nombre = 'Copa Tropical' AND i.nombre = 'Papaya';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.05 FROM productos p, insumos i
WHERE p.nombre = 'Copa Tropical' AND i.nombre = 'Crema de leche';

-- COPA AMOR
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.20 FROM productos p, insumos i
WHERE p.nombre = 'Copa Amor' AND i.nombre = 'Helado';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.05 FROM productos p, insumos i
WHERE p.nombre = 'Copa Amor' AND i.nombre = 'Fresas';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.02 FROM productos p, insumos i
WHERE p.nombre = 'Copa Amor' AND i.nombre = 'Chocolate';

-- COPA MIX
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.20 FROM productos p, insumos i
WHERE p.nombre = 'Copa Mix' AND i.nombre = 'Helado';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.10 FROM productos p, insumos i
WHERE p.nombre = 'Copa Mix' AND i.nombre = 'Galletas';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.02 FROM productos p, insumos i
WHERE p.nombre = 'Copa Mix' AND i.nombre = 'Chocolate';

-- COPA PAYASO
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.15 FROM productos p, insumos i
WHERE p.nombre = 'Copa Payaso' AND i.nombre = 'Helado';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.10 FROM productos p, insumos i
WHERE p.nombre = 'Copa Payaso' AND i.nombre = 'Galletas';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.02 FROM productos p, insumos i
WHERE p.nombre = 'Copa Payaso' AND i.nombre = 'Granola';

-- BANANA SPLIT
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.25 FROM productos p, insumos i
WHERE p.nombre = 'Banana Split' AND i.nombre = 'Helado';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.15 FROM productos p, insumos i
WHERE p.nombre = 'Banana Split' AND i.nombre = 'Bananas';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.05 FROM productos p, insumos i
WHERE p.nombre = 'Banana Split' AND i.nombre = 'Crema de leche';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.03 FROM productos p, insumos i
WHERE p.nombre = 'Banana Split' AND i.nombre = 'Chocolate';

-- FRESAS CON CREMA
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.15 FROM productos p, insumos i
WHERE p.nombre = 'Fresas con Crema' AND i.nombre = 'Fresas';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.10 FROM productos p, insumos i
WHERE p.nombre = 'Fresas con Crema' AND i.nombre = 'Crema de leche';

-- DURAZNOS CON CREMA
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.15 FROM productos p, insumos i
WHERE p.nombre = 'Duraznos con Crema' AND i.nombre = 'Duraznos';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.10 FROM productos p, insumos i
WHERE p.nombre = 'Duraznos con Crema' AND i.nombre = 'Crema de leche';

-- ENSALADA DE FRUTAS
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.04 FROM productos p, insumos i
WHERE p.nombre = 'Ensalada de Frutas' AND i.nombre = 'Fresas';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.04 FROM productos p, insumos i
WHERE p.nombre = 'Ensalada de Frutas' AND i.nombre = 'Bananas';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.04 FROM productos p, insumos i
WHERE p.nombre = 'Ensalada de Frutas' AND i.nombre = 'Piña';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.04 FROM productos p, insumos i
WHERE p.nombre = 'Ensalada de Frutas' AND i.nombre = 'Papaya';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.04 FROM productos p, insumos i
WHERE p.nombre = 'Ensalada de Frutas' AND i.nombre = 'Manzanas';

-- COPA FRISKY
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.20 FROM productos p, insumos i
WHERE p.nombre = 'Copa Frisky' AND i.nombre = 'Helado';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.10 FROM productos p, insumos i
WHERE p.nombre = 'Copa Frisky' AND i.nombre = 'Galletas';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.03 FROM productos p, insumos i
WHERE p.nombre = 'Copa Frisky' AND i.nombre = 'Chocolate';

-- FROZEN DE SABORES
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.15 FROM productos p, insumos i
WHERE p.nombre = 'Frozen de Sabores' AND i.nombre = 'Leche';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.02 FROM productos p, insumos i
WHERE p.nombre = 'Frozen de Sabores' AND i.nombre = 'Azúcar';

-- GRANIZADO DE SABORES
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.03 FROM productos p, insumos i
WHERE p.nombre = 'Granizado de Sabores' AND i.nombre = 'Azúcar';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.05 FROM productos p, insumos i
WHERE p.nombre = 'Granizado de Sabores' AND i.nombre = 'Fresas';

-- GRANIZADO NATURAL
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.02 FROM productos p, insumos i
WHERE p.nombre = 'Granizado Natural' AND i.nombre = 'Azúcar';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.05 FROM productos p, insumos i
WHERE p.nombre = 'Granizado Natural' AND i.nombre = 'Piña';

-- HELADO DE PALO
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.10 FROM productos p, insumos i
WHERE p.nombre = 'Helado de Palo' AND i.nombre = 'Helado';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.02 FROM productos p, insumos i
WHERE p.nombre = 'Helado de Palo' AND i.nombre = 'Chocolate';

-- SÁNDUCHES
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 2 FROM productos p, insumos i
WHERE p.nombre = 'Sánduches' AND i.nombre = 'Pan';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.05 FROM productos p, insumos i
WHERE p.nombre = 'Sánduches' AND i.nombre = 'Jamón';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.05 FROM productos p, insumos i
WHERE p.nombre = 'Sánduches' AND i.nombre = 'Queso';

-- CREPES
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.08 FROM productos p, insumos i
WHERE p.nombre = 'Crepes' AND i.nombre = 'Harina';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 1 FROM productos p, insumos i
WHERE p.nombre = 'Crepes' AND i.nombre = 'Huevos';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.10 FROM productos p, insumos i
WHERE p.nombre = 'Crepes' AND i.nombre = 'Leche';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.02 FROM productos p, insumos i
WHERE p.nombre = 'Crepes' AND i.nombre = 'Azúcar';

-- WAFFLES
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.10 FROM productos p, insumos i
WHERE p.nombre = 'Waffles' AND i.nombre = 'Harina';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 1 FROM productos p, insumos i
WHERE p.nombre = 'Waffles' AND i.nombre = 'Huevos';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.10 FROM productos p, insumos i
WHERE p.nombre = 'Waffles' AND i.nombre = 'Leche';

-- DESAYUNO
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 2 FROM productos p, insumos i
WHERE p.nombre = 'Desayuno' AND i.nombre = 'Pan';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 2 FROM productos p, insumos i
WHERE p.nombre = 'Desayuno' AND i.nombre = 'Huevos';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.05 FROM productos p, insumos i
WHERE p.nombre = 'Desayuno' AND i.nombre = 'Queso';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.05 FROM productos p, insumos i
WHERE p.nombre = 'Desayuno' AND i.nombre = 'Jamón';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.01 FROM productos p, insumos i
WHERE p.nombre = 'Desayuno' AND i.nombre = 'Café';

-- AFFOGATO
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.01 FROM productos p, insumos i
WHERE p.nombre = 'Affogato' AND i.nombre = 'Café';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.10 FROM productos p, insumos i
WHERE p.nombre = 'Affogato' AND i.nombre = 'Helado';

-- LATTE FRÍO
INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.015 FROM productos p, insumos i
WHERE p.nombre = 'Latte Frío' AND i.nombre = 'Café';

INSERT OR IGNORE INTO recetas (producto_id, insumo_id, cantidad)
SELECT p.id, i.id, 0.20 FROM productos p, insumos i
WHERE p.nombre = 'Latte Frío' AND i.nombre = 'Leche';

-- =========================================
-- 7. USUARIOS DE DEMOSTRACION
-- =========================================

INSERT OR IGNORE INTO usuarios
(nombre, correo, password_hash, rol, activo)
VALUES
(
    'Administrador',
    'admin@rosinelda.demo',
    '$2b$10$w9brana2ZOndPReIdCzvXufd4fDE7458DpEeg8Vb.1g4CRjmovLkm',
    'admin',
    1
),
(
    'Cajero',
    'cajero@rosinelda.demo',
    '$2b$10$3Hywaee2rXZoV/zBfNoCG.IoQ8k/GUm1FBT9hW8fAkyHNUno0ppF2',
    'cajero',
    1
);

-- =========================================
-- 8. SABORES, CONOS Y TOPPINGS
-- =========================================

-- SABORES
INSERT OR IGNORE INTO productos
(nombre, descripcion, precio_centavos, categoria_id, imagen, activo)
VALUES
('Vainilla', 'Helado de sabor vainilla', 100, 1, '/imagenes/sabor-vainilla.jpg', 1),
('Chocolate', 'Helado de sabor chocolate', 100, 1, '/imagenes/sabor-chocolate.jpg', 1),
('Fresa', 'Helado de sabor fresa', 100, 1, '/imagenes/sabor-fresa.jpg', 1),
('Mora', 'Helado de sabor mora', 100, 1, '/imagenes/sabor-mora.jpg', 1),
('Oreo', 'Helado de sabor Oreo', 125, 1, '/imagenes/sabor-oreo.jpg', 1),
('Chicle', 'Helado de sabor chicle', 100, 1, '/imagenes/sabor-chicle.jpg', 1);

-- CONOS
INSERT OR IGNORE INTO productos
(nombre, descripcion, precio_centavos, categoria_id, imagen, activo)
VALUES
('Cono sencillo', 'Cono tradicional para helado', 100, 2, '/imagenes/cono-sencillo.jpg', 1),
('Cono de chocolate', 'Cono cubierto de chocolate', 150, 2, '/imagenes/cono-chocolate.jpg', 1),
('Cono doble', 'Cono para dos porciones de helado', 200, 2, '/imagenes/cono-doble.jpg', 1);

-- TOPPINGS
INSERT OR IGNORE INTO productos
(nombre, descripcion, precio_centavos, categoria_id, imagen, activo)
VALUES
('Chispas de chocolate', 'Decoración de chocolate', 50, 4, '/imagenes/topping-chispas.jpg', 1),
('Gomitas', 'Gomitas dulces para helado', 50, 4, '/imagenes/topping-gomitas.jpg', 1),
('Maní', 'Maní triturado', 50, 4, '/imagenes/topping-mani.jpg', 1),
('Galleta Oreo', 'Trozos de galleta Oreo', 75, 4, '/imagenes/topping-oreo.jpg', 1),
('Salsa de chocolate', 'Salsa dulce de chocolate', 50, 4, '/imagenes/topping-salsa.jpg', 1),
('Crema chantilly', 'Crema chantilly para decorar', 75, 4, '/imagenes/topping-chantilly.jpg', 1);
