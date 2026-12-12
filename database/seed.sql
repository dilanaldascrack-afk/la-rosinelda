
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
SELECT 'Granizado de Sabores', 'Granizado de diferentes sabores', 200, id, '/imagenes/12Granizado-de-sabores.jpg'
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