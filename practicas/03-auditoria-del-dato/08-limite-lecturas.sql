-- =====================================================================
-- 03-auditoria-del-dato / 08-limite-lecturas.sql
-- Tema 3.2: "El límite del disparador: las lecturas"
-- Sesión: ADMINISTRADOR
-- =====================================================================

\echo '== No existe disparador para SELECT (el error es esperado) =='
CREATE TRIGGER trg_lectura_clientes
AFTER SELECT ON clientes
FOR EACH ROW EXECUTE FUNCTION auditoria.registrar_cambio_cliente();

\echo '== Una lectura del RFC por la aplicación... =='
\! psql "postgresql://app_ventas:Ventas_Practica_2026@127.0.0.1/comercial?application_name=app-ventas-web" -c "SELECT nombre, rfc FROM clientes WHERE id = 3"

SELECT pg_sleep(0.5);

\echo '== ...no aparece en la auditoría ni en la bitácora (log_statement = mod) =='
SELECT count(*) AS lecturas_en_bitacora
FROM dba.bitacora WHERE linea LIKE '%SELECT nombre, rfc FROM clientes WHERE id = 3%';

-- Alternativas:
--   log_statement = 'all'                      -> TODAS las consultas de TODAS las tablas
--   entregar el dato con una función que registre su uso -> cambiar la aplicación
--   pgaudit (auditoría de objeto)              -> práctica 04
