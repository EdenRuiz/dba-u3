-- =====================================================================
-- 08-gobierno-datos / 01-calidad-datos.sql
-- Tema 3.4: "Calidad desde la operación" + "El DBA detecta, el propietario decide"
-- Sesión: ADMINISTRADOR
-- =====================================================================

-- Altas que llegaron desde otro sistema (con problemas de calidad, a propósito)
INSERT INTO clientes (id, nombre, correo, rfc, telefono, ciudad) VALUES
    (7, 'Ana Lopez',  'Ana.Lopez@example.test',  'LOAA850315AB', '6671112233', 'Culiacan'),
    (8, 'Jorge Díaz', 'jorge.diaz@example.test', NULL,           '6678889900', 'Culiacán')
ON CONFLICT (id) DO NOTHING;

\echo '== Verificación 1: correos duplicados (sin distinguir mayúsculas) =='
SELECT lower(correo) AS correo_normalizado, count(*) AS registros,
       string_agg(id::text, ', ' ORDER BY id) AS ids
FROM clientes
GROUP BY lower(correo)
HAVING count(*) > 1;

\echo '== Verificación 2: RFC ausente o con formato inválido =='
-- La expresión verifica el FORMATO para la práctica. No valida el RFC ante el SAT.
SELECT id, nombre, rfc
FROM clientes
WHERE rfc IS NULL OR rfc !~ '^[A-ZÑ&]{3,4}[0-9]{6}[A-Z0-9]{3}$'
ORDER BY id;

\echo '== Verificación 3: posibles duplicados por nombre (sin acentos ni mayúsculas) =='
SELECT translate(lower(nombre), 'áéíóúñ', 'aeioun') AS nombre_normalizado,
       string_agg(id::text, ', ' ORDER BY id) AS ids
FROM clientes
GROUP BY 1 HAVING count(*) > 1;

-- El DBA DETECTA, REGISTRA y ESCALA. NO corrige por su cuenta.
-- Restricciones que el DBA PROPONDRÍA (no las ejecutes: decide el propietario):
--   CREATE UNIQUE INDEX ux_clientes_correo ON clientes (lower(correo));
--   ALTER TABLE clientes ADD CONSTRAINT ck_rfc_formato
--         CHECK (rfc ~ '^[A-ZÑ&]{3,4}[0-9]{6}[A-Z0-9]{3}$') NOT VALID;
-- Si el propietario autoriza corregir un dato, la tabla de auditoría debe dejar evidencia
-- (el disparador lo hace solo, siempre que esté habilitado).
