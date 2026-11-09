-- =====================================================================
-- 04-pgaudit-opcional / 05-leer-audit.sql
-- Tema 3.2: interpretar las líneas AUDIT y "Advertencias del propio pgaudit"
-- Sesión: ADMINISTRADOR
-- =====================================================================

\echo '== Líneas AUDIT (formato: TIPO,id_sentencia,id_subsentencia,CLASE,COMANDO,TIPO_OBJETO,OBJETO,SENTENCIA,PARÁMETROS) =='
SELECT num, regexp_replace(linea, '^\S+ (\S+) \S+ \[\d+\] ', '\1 ') AS linea
FROM dba.bitacora
WHERE linea LIKE '%AUDIT:%'
ORDER BY num;

\echo '== ¿Se auditó la lectura de nombre, ciudad? (debe ser 0) =='
SELECT count(*) AS lecturas_sin_rfc_auditadas
FROM dba.bitacora
WHERE linea LIKE '%AUDIT:%' AND linea LIKE '%SELECT nombre, ciudad%';

-- Advertencias del README oficial de pgaudit:
--   * Volumen: puede generar MUCHOS registros, agotar disco y afectar la latencia.
--     Limita el alcance con auditoría de OBJETO, como aquí.
--   * Los superusuarios no pueden auditarse de forma confiable.
--   * La línea AUDIT no incluye el usuario: lo aporta log_line_prefix (user=%u).
--   * Sin shared_preload_libraries la extensión no registra nada.
