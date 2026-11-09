-- =====================================================================
-- 02-bitacora-postgresql / 02-configuracion-por-defecto.sql
-- Tema 3.2: "Parámetros que controlan la bitácora" (configuración por defecto)
-- Sesión: ADMINISTRADOR
-- =====================================================================

\echo '== Parámetros de registro y su origen =='
SELECT name, setting, source
FROM pg_settings
WHERE name IN ('logging_collector', 'log_connections', 'log_disconnections',
               'log_line_prefix', 'log_statement', 'log_min_error_statement')
ORDER BY name;

-- Pregunta: con estos valores, ¿quedaría registrado quién se conecta?
-- ¿qué ejecuta? ¿desde qué IP? Escribe tu respuesta ANTES del paso 03.
