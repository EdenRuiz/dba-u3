-- =====================================================================
-- 02-bitacora-postgresql / 09-privilegios-y-estructura.sql
-- Tema 3.1 / 3.2: "Privilegios y estructura" con log_statement = 'ddl'
-- Sesión: ADMINISTRADOR
-- =====================================================================

-- Cambios de privilegios (DCL): 'ddl' también registra GRANT y REVOKE
REVOKE UPDATE ON clientes FROM soporte_ana;
GRANT UPDATE ON clientes TO app_ventas;

-- Cambio de estructura
ALTER TABLE clientes ADD COLUMN IF NOT EXISTS segmento VARCHAR(20);

\echo '== Lo que registró la bitácora =='
SELECT num, linea FROM dba.bitacora
WHERE linea ~ 'statement: (REVOKE|GRANT|ALTER TABLE)'
ORDER BY num DESC LIMIT 5;

-- client=[local] indica una conexión por el socket local del servidor.
