-- =====================================================================
-- 02-roles-unidad2.sql
-- Estado heredado de la Unidad 2: usuarios, roles y privilegios.
-- Contraseñas DE PRÁCTICA. En evidencias se sustituyen por <REDACTED>.
--
-- Este script se ejecuta con log_statement = 'none', por eso estas
-- contraseñas no quedan en la bitácora (compáralo con la práctica 02-09).
-- =====================================================================

-- Cuenta de la aplicación de ventas
CREATE ROLE app_ventas LOGIN PASSWORD 'Ventas_Practica_2026';
GRANT SELECT, INSERT, UPDATE ON public.clientes TO app_ventas;

-- Cuenta de una persona de soporte (privilegio de más, heredado)
CREATE ROLE soporte_ana LOGIN PASSWORD 'Soporte_Practica_2026';
GRANT SELECT, UPDATE ON public.clientes TO soporte_ana;

-- Sin privilegios por omisión sobre el esquema público
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
