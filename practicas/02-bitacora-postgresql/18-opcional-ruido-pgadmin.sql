-- =====================================================================
-- 02-bitacora-postgresql / 18-opcional-ruido-pgadmin.sql   (OPCIONAL)
-- Tema 3.1: "No todo merece registrarse" — el ruido de una herramienta gráfica
-- Requisito: pasos 01 a 13 y pgAdmin levantado:
--     docker compose --profile gui up -d      ->  http://localhost:5050
-- Sesión: ADMINISTRADOR
-- =====================================================================

-- 1. Antes de ejecutar este archivo, abre pgAdmin, conéctate al servidor
--    "U3 · comercial (app_ventas)" y abre la tabla clientes
--    (clic derecho > View/Edit Data > All Rows). Luego vuelve aquí.

\echo '== Conexiones de pgAdmin: ¿desde dónde entró y con qué regla? =='
SELECT num, regexp_replace(linea, '^\S+ (\S+) \S+ \[\d+\] ', '\1 ') AS linea
FROM dba.bitacora
WHERE linea ~ 'app=pgAdmin' AND linea ~ '(connection authorized|authentication failed)'
ORDER BY num DESC LIMIT 5;

-- 2. Ahora sube temporalmente el nivel a 'all' para ver TODO lo que consulta pgAdmin
ALTER SYSTEM SET log_statement = 'all';
SELECT pg_reload_conf();
SELECT pg_sleep(1);

\echo ''
\echo '>>> En pgAdmin: refresca el árbol del servidor y vuelve a abrir la tabla clientes.'
\prompt 'Presiona Enter cuando hayas hecho clic en pgAdmin... ' continuar

\echo '== 3. Sentencias registradas por aplicación con log_statement = all =='
SELECT substring(linea FROM 'app=(.*?) client=') AS aplicacion,
       count(*) AS sentencias
FROM dba.bitacora
WHERE linea LIKE '%statement:%'
  AND substring(linea FROM '^(\S+ \S+)')::timestamp > now() AT TIME ZONE 'UTC' - interval '10 minutes'
GROUP BY 1 ORDER BY 2 DESC;

\echo '== Ejemplo de lo que consulta pgAdmin por su cuenta =='
SELECT left(substring(linea FROM 'statement: (.*)$'), 100) AS sentencia
FROM dba.bitacora
WHERE linea ~ 'app=pgAdmin' AND linea LIKE '%statement:%'
ORDER BY num DESC LIMIT 8;

-- 4. Regresa al nivel de la unidad
ALTER SYSTEM SET log_statement = 'mod';
SELECT pg_reload_conf();

-- Preguntas:
--  * ¿Cuántas sentencias generó pgAdmin por unos cuantos clics? ¿Cuántas eran del usuario?
--  * ¿Por qué 'all' es un mal valor por defecto (volumen, costo, datos sensibles)?
--  * pgAdmin entró como app_ventas: ¿la bitácora distingue a la aplicación real de una persona
--    usando la credencial de la aplicación desde una herramienta gráfica? ¿Qué campo lo delata?
