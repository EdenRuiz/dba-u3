-- =====================================================================
-- 02-bitacora-postgresql / 06-reglas-autenticacion.sql
-- Tema 3.1: "Accesos fallidos: revisa las reglas de autenticación"
-- Sesión: ADMINISTRADOR
-- =====================================================================

\echo '== Reglas de pg_hba.conf que aplican a todas las bases =='
SELECT line_number, type, database, user_name, address, auth_method
FROM pg_hba_file_rules
WHERE database = '{all}'
ORDER BY line_number;

-- Con 'trust', cualquier conexión que coincida con la regla entra SIN contraseña:
-- nunca verás un acceso fallido desde 127.0.0.1. Compruébalo:
\echo '== Prueba: contraseña incorrecta con la regla trust =='
\! psql "postgresql://app_ventas:incorrecta@127.0.0.1/comercial" -c "SELECT 'Entré con una contraseña incorrecta' AS resultado"

-- Siguiente paso: 07-corregir-pg-hba.sh cambia 'trust' por 'scram-sha-256'
-- en las reglas host de 127.0.0.1 y ::1 y recarga la configuración.
