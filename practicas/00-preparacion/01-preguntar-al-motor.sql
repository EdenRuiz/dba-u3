-- =====================================================================
-- 00-preparacion / 01-preguntar-al-motor.sql
-- Tema: "El gestor primero, el despliegue después"
-- Sesión: ADMINISTRADOR
--   docker compose exec postgres psql -U postgres -d comercial
--   comercial=# \i /practicas/00-preparacion/01-preguntar-al-motor.sql
-- =====================================================================

\echo '== ¿Qué versión de PostgreSQL es? =='
SELECT version();

\echo '== ¿Dónde están los datos, la configuración y las reglas de autenticación? =='
SHOW data_directory;
SHOW config_file;
SHOW hba_file;

\echo '== ¿Dónde está la bitácora vigente? (relativa al directorio de datos) =='
SHOW logging_collector;
SHOW log_directory;
SELECT pg_current_logfile();

\echo '== ¿Con quién estoy conectado? =='
SELECT current_user, session_user, current_database(), inet_client_addr();

\echo '== Base de práctica =='
SELECT * FROM clientes ORDER BY id;

-- Recuerda: las órdenes que empiezan con "\" (\q, \x, \i, \password)
-- son METACOMANDOS: los ejecuta psql (el cliente), no el servidor.
