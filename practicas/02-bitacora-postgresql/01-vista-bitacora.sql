-- =====================================================================
-- 02-bitacora-postgresql / 01-vista-bitacora.sql
-- Tema 3.2: "El servidor administra su bitácora" y "Leer y filtrar con SQL"
-- Sesión: ADMINISTRADOR (\i /practicas/02-bitacora-postgresql/01-vista-bitacora.sql)
-- =====================================================================

\echo '== El colector ya está encendido (lo encendió la inicialización del contenedor) =='
SELECT name, setting, source, pending_restart
FROM pg_settings WHERE name IN ('logging_collector', 'log_directory', 'log_filename');

\echo '== Archivo de bitácora vigente =='
SELECT pg_current_logfile();

-- Esquema sin acceso público para las herramientas del DBA
CREATE SCHEMA IF NOT EXISTS dba;
REVOKE ALL ON SCHEMA dba FROM PUBLIC;

-- Vista 1: el archivo VIGENTE, una fila por línea
CREATE OR REPLACE VIEW dba.bitacora AS
SELECT t.n AS num, t.linea
FROM regexp_split_to_table(pg_read_file(pg_current_logfile()), E'\n')
     WITH ORDINALITY AS t(linea, n)
WHERE t.linea <> '';

-- Vista 2: TODOS los archivos de log_directory.
-- Cada reinicio abre un archivo nuevo; esta vista evita "perder" lo anterior
-- al consultarlo (los archivos siguen ahí hasta que alguien los rota o borra).
CREATE OR REPLACE VIEW dba.bitacora_historica AS
SELECT f.name AS archivo, f.modification AS modificado, t.n AS num, t.linea
FROM pg_ls_logdir() AS f
CROSS JOIN LATERAL regexp_split_to_table(
        pg_read_file(current_setting('log_directory') || '/' || f.name), E'\n')
     WITH ORDINALITY AS t(linea, n)
WHERE t.linea <> '' AND f.name LIKE '%.log';

\echo '== Últimas 10 líneas =='
SELECT num, linea FROM dba.bitacora ORDER BY num DESC LIMIT 10;

\echo '== Archivos de bitácora disponibles =='
SELECT name, size, modification FROM pg_ls_logdir() ORDER BY modification;

-- Consultas de ejemplo para usar durante toda la unidad:
--   SELECT linea FROM dba.bitacora WHERE linea LIKE '%statement:%';            -- sentencias
--   SELECT linea FROM dba.bitacora WHERE linea ~ '(FATAL|ERROR)';              -- expresión regular
--   SELECT count(*) FROM dba.bitacora WHERE linea LIKE '%password authentication failed%';
