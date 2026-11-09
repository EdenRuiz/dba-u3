-- =====================================================================
-- 04-pgaudit-opcional / 01-verificar-disponibilidad.sql
-- Tema 3.2: "pgaudit (práctica avanzada opcional)"
-- Sesión: ADMINISTRADOR
--
-- pgaudit NO forma parte de la distribución básica de PostgreSQL.
-- En este laboratorio el paquete ya está instalado en la imagen
-- (postgres/Dockerfile), pero la biblioteca todavía NO está cargada.
-- =====================================================================

\echo '== ¿Está instalado el paquete? =='
SELECT name, default_version, installed_version
FROM pg_available_extensions WHERE name = 'pgaudit';

\echo '== Intento de crear la extensión (el error es esperado) =='
CREATE EXTENSION pgaudit;

\echo '== ¿Qué bibliotecas se cargan al arrancar? =='
SHOW shared_preload_libraries;
