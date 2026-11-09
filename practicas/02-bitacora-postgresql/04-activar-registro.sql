-- =====================================================================
-- 02-bitacora-postgresql / 04-activar-registro.sql
-- Tema 3.2: "Configurar con ALTER SYSTEM" y "El cambio de configuración queda registrado"
-- Sesión: ADMINISTRADOR
-- =====================================================================

ALTER SYSTEM SET log_connections = on;
ALTER SYSTEM SET log_disconnections = on;
ALTER SYSTEM SET log_line_prefix = '%m [%p] user=%u db=%d app=%a client=%h ';
ALTER SYSTEM SET log_statement = 'ddl';
SELECT pg_reload_conf();

-- pg_reload_conf() es ASÍNCRONA: damos un momento antes de verificar
SELECT pg_sleep(1);

\echo '== Configuración vista por ESTA sesión =='
SELECT name, setting FROM pg_settings
WHERE name IN ('log_connections', 'log_disconnections', 'log_statement') ORDER BY name;
-- log_connections y log_disconnections se fijan AL INICIAR cada sesión:
-- esta sesión ya estaba abierta, por eso todavía los ve en 'off'.
-- Abrimos una sesión nueva (metacomando \connect) y volvemos a preguntar:
\connect comercial

\echo '== Configuración vigente (sesión nueva) =='
SELECT name, setting, source, sourcefile
FROM pg_settings
WHERE name IN ('log_connections', 'log_disconnections', 'log_line_prefix', 'log_statement')
ORDER BY name;

\echo '== Lo que quedó en la bitácora =='
SELECT num, linea FROM dba.bitacora WHERE linea LIKE '%parameter%' ORDER BY num DESC;

-- Observa: quedó el NUEVO estado y cuándo entró en vigor (proceso principal),
-- pero NO las sentencias ALTER SYSTEM: cuando se ejecutaron, log_statement aún era 'none'.
-- Los valores se guardaron en postgresql.auto.conf:
\echo '== postgresql.auto.conf =='
SELECT pg_read_file('postgresql.auto.conf');
