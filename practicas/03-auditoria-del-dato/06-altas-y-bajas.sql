-- =====================================================================
-- 03-auditoria-del-dato / 06-altas-y-bajas.sql
-- Tema 3.2: "Altas y bajas" — y el conflicto con la retención
-- Sesión: ADMINISTRADOR
-- =====================================================================

INSERT INTO clientes (id, nombre, correo, rfc, telefono, ciudad)
VALUES (6, 'Rubén Pérez', 'ruben.perez@example.test', 'RUPE950101AAA', '6676667788', 'Navolato');

DELETE FROM clientes WHERE id = 6;

\echo '== Historial del RFC en la auditoría =='
SELECT id_evento, usuario_sesion, aplicacion, operacion, id_cliente,
       valores_antes   ->> 'rfc' AS rfc_antes,
       valores_despues ->> 'rfc' AS rfc_despues
FROM auditoria.cambios_clientes
ORDER BY id_evento;

\echo '== ¿Sigue existiendo el cliente 6? =='
SELECT count(*) AS en_clientes FROM clientes WHERE id = 6;
SELECT count(*) AS en_auditoria FROM auditoria.cambios_clientes WHERE id_cliente = 6;

-- El cliente 6 ya no existe en clientes, pero SUS DATOS siguen en la auditoría.
-- Conflicto con la política de retención (Unidad 2): ¿quién decide cuánto se conserva?
-- Lo retomarás en 06-conservacion-interpretacion y 07-politicas.

-- Un UPDATE sin WHERE: UNA línea en la bitácora, UNA fila por registro en la auditoría.
UPDATE clientes SET segmento = 'general';

\echo '== Filas de auditoría generadas por un solo UPDATE sin WHERE =='
SELECT count(*) AS filas_auditoria
FROM auditoria.cambios_clientes
WHERE operacion = 'UPDATE' AND valores_despues ->> 'segmento' = 'general'
  AND valores_antes ->> 'segmento' IS NULL;

SELECT count(*) AS lineas_bitacora
FROM dba.bitacora WHERE linea LIKE '%statement: UPDATE clientes SET segmento = ''general''%';
