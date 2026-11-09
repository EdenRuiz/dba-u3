-- =====================================================================
-- 02-bitacora-postgresql / 05-prioridad-configuracion.sql
-- Tema 3.2: "Cuidado con la prioridad de la configuración"
-- Sesión: ADMINISTRADOR
--
--   1. Opciones -c al arrancar el servidor     (mayor prioridad)
--   2. postgresql.auto.conf  <- ALTER SYSTEM
--   3. postgresql.conf                          (menor prioridad)
-- =====================================================================

\echo '== ¿De dónde viene cada valor? =='
SELECT name, setting, source, sourcefile, sourceline
FROM pg_settings
WHERE name IN ('log_statement', 'logging_collector', 'listen_addresses', 'port')
ORDER BY name;

-- En este laboratorio el docker-compose.yml NO usa "-c log_statement=...".
-- Si lo hiciera, source mostraría 'command line' y ALTER SYSTEM no surtiría efecto.
--
-- EXPERIMENTO OPCIONAL (en tu equipo):
--   1. En docker-compose.yml, dentro del servicio postgres, agrega:
--        command: ["postgres", "-c", "log_statement=none"]
--   2. docker compose up -d
--   3. Ejecuta de nuevo este archivo: source = 'command line'
--   4. ALTER SYSTEM SET log_statement = 'mod'; SELECT pg_reload_conf();
--      ¿Cambió el valor? ¿Por qué?
--   5. Quita la línea "command:" y vuelve a ejecutar docker compose up -d
