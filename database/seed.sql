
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