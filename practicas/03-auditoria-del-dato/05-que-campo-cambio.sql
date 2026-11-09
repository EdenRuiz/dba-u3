-- =====================================================================
-- 03-auditoria-del-dato / 05-que-campo-cambio.sql
-- Tema 3.2: "¿Qué campo cambió?" — comparar antes y después campo por campo
-- Sesión: ADMINISTRADOR
-- =====================================================================

SELECT a.id_evento,
       a.usuario_sesion,
       a.ip_cliente,
       d.key                      AS campo,
       a.valores_antes ->> d.key  AS antes,
       d.value #>> '{}'           AS despues
FROM auditoria.cambios_clientes a
CROSS JOIN LATERAL jsonb_each(a.valores_despues) d
WHERE a.operacion = 'UPDATE'
  AND a.valores_antes -> d.key IS DISTINCT FROM d.value
ORDER BY a.id_evento;

-- Con el valor "antes", facturación PUEDE restaurar el RFC correcto.
-- (No lo restaures todavía: la decisión le corresponde al PROPIETARIO del dato, tema 3.4.)
--
-- Cómo se vería la restauración, una vez autorizada:
--   UPDATE clientes SET rfc = (SELECT valores_antes->>'rfc' FROM auditoria.cambios_clientes WHERE id_evento = 1)
--   WHERE id = 3;
