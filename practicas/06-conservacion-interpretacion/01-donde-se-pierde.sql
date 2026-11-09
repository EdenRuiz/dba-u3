-- =====================================================================
-- 06-conservacion-interpretacion / 01-donde-se-pierde.sql
-- Tema 3.2: "Cómo se pierde la evidencia sin que nadie la borre"
-- Sesión: ADMINISTRADOR
-- =====================================================================

\echo '== Archivos de bitácora en el servidor (cada reinicio abre uno nuevo) =='
SELECT name, size, modification FROM pg_ls_logdir() ORDER BY modification;

\echo '== Parámetros de rotación vigentes =='
SELECT name, setting, unit FROM pg_settings
WHERE name IN ('log_directory', 'log_filename', 'log_rotation_age',
               'log_rotation_size', 'log_truncate_on_rotation')
ORDER BY name;

\echo '== ¿Cuántas líneas ve cada vista? =='
SELECT 'dba.bitacora (archivo vigente)'      AS vista, count(*) AS lineas FROM dba.bitacora
UNION ALL
SELECT 'dba.bitacora_historica (todos)',              count(*)           FROM dba.bitacora_historica;

\echo '== Tamaño de la tabla de auditoría (también hay que conservarla... o depurarla) =='
SELECT count(*) AS eventos,
       pg_size_pretty(pg_total_relation_size('auditoria.cambios_clientes')) AS tamano,
       min(momento) AS primero, max(momento) AS ultimo
FROM auditoria.cambios_clientes;

-- Recuerda dónde vive todo esto en el laboratorio: en el VOLUMEN pg_data.
--   docker compose down -v   -> borra el volumen: bitácoras, auditoría y datos desaparecen.
-- Equivale a "los servidores se reinstalan cada semana sin conservar sus archivos de bitácora".
