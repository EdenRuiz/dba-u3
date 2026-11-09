-- =====================================================================
-- 02-bitacora-postgresql / 12-nivel-mod.sql
-- Tema 3.2: "Niveles de log_statement" — pasar de 'ddl' a 'mod'
-- Sesión: ADMINISTRADOR
--
--   none : nada
--   ddl  : CREATE, ALTER, DROP, y también GRANT, REVOKE, COMMENT
--   mod  : lo anterior + INSERT, UPDATE, DELETE, TRUNCATE, COPY FROM
--   all  : todo, incluidas las consultas SELECT
-- =====================================================================

ALTER SYSTEM SET log_statement = 'mod';
SELECT pg_reload_conf();
SELECT pg_sleep(1);

SELECT name, setting, source FROM pg_settings WHERE name = 'log_statement';

\echo '== Esta vez la sentencia ALTER SYSTEM sí quedó (log_statement ya era ddl) =='
SELECT num, linea FROM dba.bitacora
WHERE linea ~ '(ALTER SYSTEM SET log_statement|"log_statement" changed)'
ORDER BY num DESC LIMIT 4;
