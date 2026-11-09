-- =====================================================================
-- 04-pgaudit-opcional / 03-configurar-auditoria-objeto.sql
-- Tema 3.2: "Auditoría de objeto con pgaudit"
-- Requisito: 02-cargar-biblioteca.sql + reinicio del servicio
-- Sesión: ADMINISTRADOR
-- =====================================================================

SHOW shared_preload_libraries;

CREATE EXTENSION IF NOT EXISTS pgaudit;
SELECT extname, extversion FROM pg_extension WHERE extname = 'pgaudit';

-- El rol auditor NO inicia sesión. Sus privilegios son un FILTRO:
-- pgaudit registra toda operación sobre las columnas que este rol "podría" usar.
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'auditor_datos') THEN
        CREATE ROLE auditor_datos NOLOGIN;
    END IF;
END $$;

GRANT SELECT (rfc, telefono), UPDATE (rfc, telefono) ON clientes TO auditor_datos;

ALTER SYSTEM SET pgaudit.log = 'role, ddl';           -- auditoría de SESIÓN: cambios de roles y DDL
ALTER SYSTEM SET pgaudit.role = 'auditor_datos';      -- auditoría de OBJETO: columnas de auditor_datos
ALTER SYSTEM SET log_line_prefix = '%m [%p] user=%u db=%d app=%a client=%h ';
SELECT pg_reload_conf();
SELECT pg_sleep(1);

\connect comercial
SELECT name, setting FROM pg_settings WHERE name LIKE 'pgaudit.%' AND name IN ('pgaudit.log', 'pgaudit.role');

\echo '== Columnas que se auditan (privilegios de auditor_datos) =='
SELECT grantee, table_name, column_name, privilege_type
FROM information_schema.column_privileges
WHERE grantee = 'auditor_datos' ORDER BY column_name, privilege_type;
