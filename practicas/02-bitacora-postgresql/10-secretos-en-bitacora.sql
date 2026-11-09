-- =====================================================================
-- 02-bitacora-postgresql / 10-secretos-en-bitacora.sql
-- Tema 3.2: "La bitácora también filtra secretos"
-- Sesión: ADMINISTRADOR
-- =====================================================================

CREATE ROLE rol_temporal LOGIN PASSWORD 'Temporal_Practica_2026';

\echo '== ¿Qué quedó en la bitácora? =='
SELECT linea FROM dba.bitacora WHERE linea LIKE '%rol_temporal%';

-- Borrar el rol NO borra la línea de la bitácora:
DROP ROLE rol_temporal;

\echo '== Después del DROP ROLE, la contraseña sigue en la bitácora =='
SELECT linea FROM dba.bitacora WHERE linea LIKE '%Temporal_Practica_2026%';

-- ALTERNATIVA SEGURA (hazla a mano, es interactiva):
--   comercial=# \password app_ventas
--   (escribe dos veces: Ventas_Practica_2026)
-- psql calcula el resumen SCRAM en el CLIENTE y envía solo eso:
--   ALTER USER app_ventas PASSWORD 'SCRAM-SHA-256$4096:...'
-- Luego revisa:
--   SELECT linea FROM dba.bitacora WHERE linea LIKE '%ALTER USER app_ventas%';
