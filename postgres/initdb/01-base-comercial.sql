-- =====================================================================
-- 01-base-comercial.sql
-- Comercializadora Norte S.A. de C.V. (empresa ficticia de la Unidad 2)
-- Base: comercial · Tabla: public.clientes
-- Todos los datos son FICTICIOS.
-- =====================================================================

CREATE TABLE public.clientes (
    id        BIGINT       PRIMARY KEY,
    nombre    VARCHAR(120) NOT NULL,
    correo    VARCHAR(120) NOT NULL,
    rfc       VARCHAR(13),
    telefono  VARCHAR(15),
    ciudad    VARCHAR(60)
);

INSERT INTO public.clientes (id, nombre, correo, rfc, telefono, ciudad) VALUES
    (1, 'Ana López',       'ana.lopez@example.test',       'LOAA850315ABC', '6671112233', 'Culiacán'),
    (2, 'Carlos Ruiz',     'carlos.ruiz@example.test',     'RUMC820405H12', '6672223344', 'Mazatlán'),
    (3, 'María García',    'maria.garcia@example.test',    'GAMA780912XYZ', '6671234567', 'Culiacán'),
    (4, 'Luis Hernández',  'luis.hernandez@example.test',  'HELL900220QW3', '6684445566', 'Los Mochis'),
    (5, 'Sofía Torres',    'sofia.torres@example.test',    'TOSS870730K45', '6675556677', 'Guasave');
