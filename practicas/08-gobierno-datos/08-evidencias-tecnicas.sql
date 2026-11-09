-- =====================================================================
-- 08-gobierno-datos / 08-evidencias-tecnicas.sql
-- Tema 3.4: "Afirmación o evidencia" — E1 a E4 del expediente
-- Sesión: ADMINISTRADOR
-- (09-expediente/generar-evidencias.sh las exporta a archivos con hash)
-- =====================================================================

\echo '== E1. Configuración de registro vigente (pg_settings) =='
SELECT name, setting, source, pending_restart
FROM pg_settings
WHERE name IN ('logging_collector', 'log_connections', 'log_disconnections', 'log_line_prefix',
               'log_statement', 'log_min_error_statement', 'shared_preload_libraries',
               'pgaudit.log', 'pgaudit.role')
ORDER BY name;

\echo '== E2. Privilegios vigentes sobre clientes y auditoría =='
SELECT grantee, table_schema, table_name, string_agg(privilege_type, ', ' ORDER BY privilege_type) AS privilegios
FROM information_schema.role_table_grants
WHERE table_schema IN ('public', 'auditoria', 'gobierno') AND grantee <> 'postgres'
GROUP BY grantee, table_schema, table_name
ORDER BY table_schema, table_name, grantee;

\echo '== E3. Disparador de auditoría habilitado (pg_trigger) =='
SELECT tgname, tgrelid::regclass AS tabla,
       CASE tgenabled WHEN 'O' THEN 'habilitado' WHEN 'D' THEN 'DESHABILITADO' ELSE tgenabled::text END AS estado
FROM pg_trigger WHERE tgname = 'trg_auditoria_clientes';

\echo '== E4. Muestra de la auditoría (SOLO metadatos, sin valores personales) =='
SELECT id_evento, momento, usuario_sesion, aplicacion, ip_cliente, operacion, id_cliente,
       (SELECT string_agg(k, ', ')
        FROM jsonb_object_keys(COALESCE(valores_despues, '{}')) k
        WHERE valores_antes -> k IS DISTINCT FROM valores_despues -> k) AS campos_modificados
FROM auditoria.cambios_clientes
ORDER BY id_evento DESC LIMIT 10;
