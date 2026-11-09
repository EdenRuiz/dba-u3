-- =====================================================================
-- 04-pgaudit-opcional / 02-cargar-biblioteca.sql
-- Tema 3.2: "Recargar o reiniciar: cómo saberlo"
-- Sesión: ADMINISTRADOR
-- =====================================================================

ALTER SYSTEM SET shared_preload_libraries = 'pgaudit';
SELECT pg_reload_conf();
SELECT pg_sleep(1);

\echo '== pending_restart = t  ->  la recarga NO basta, hay que reiniciar =='
SELECT name, setting, pending_restart
FROM pg_settings
WHERE name IN ('shared_preload_libraries', 'logging_collector', 'log_statement');

\echo ''
\echo '>>> AHORA reinicia el servicio. En este laboratorio (desde tu terminal, fuera de psql):'
\echo '>>>     docker compose restart postgres'
\echo '>>> Luego abre otra vez psql y continúa con 03-configurar-auditoria-objeto.sql'
\echo '>>> (En una instalación nativa sería: sudo systemctl restart postgresql, brew services restart ..., etc.)'

-- Al reiniciar se abre un ARCHIVO DE BITÁCORA NUEVO.
-- dba.bitacora solo lee el vigente; dba.bitacora_historica lee todos.
