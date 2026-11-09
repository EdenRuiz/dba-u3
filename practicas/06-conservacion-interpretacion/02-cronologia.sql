-- =====================================================================
-- 06-conservacion-interpretacion / 02-cronologia.sql
-- Tema 3.2: "Interpretar es responder preguntas" + "Reconstruir una cronología"
-- Sesión: ADMINISTRADOR
--
-- Extrae de cada línea: cuándo (%m), quién (user=), desde dónde (client=),
-- con qué aplicación (app=) y clasifica el TIPO de evento auditable.
-- Lee TODOS los archivos (dba.bitacora_historica) para no perder lo anterior a un reinicio.
-- =====================================================================

CREATE OR REPLACE VIEW dba.cronologia AS
WITH l AS (
    SELECT archivo, num, linea,
           substring(linea FROM '^(\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\.\d{3} \w+)') AS ts_txt,
           substring(linea FROM '\[(\d+)\]')        AS pid,
           substring(linea FROM 'user=(\S*)')       AS usuario,
           substring(linea FROM 'app=(\S*)')        AS aplicacion,
           substring(linea FROM 'client=(\S*)')     AS cliente,
           substring(linea FROM '(?:LOG|ERROR|FATAL|DETAIL|STATEMENT):\s+(.*)$') AS mensaje
    FROM dba.bitacora_historica
)
SELECT ts_txt::timestamptz AS momento, pid, usuario, cliente, aplicacion,
       CASE
         WHEN linea ~ 'password authentication failed'                        THEN 'Acceso fallido'
         WHEN linea ~ 'connection authorized'                                 THEN 'Acceso exitoso'
         WHEN linea ~ 'parameter ".*" changed'                                THEN 'Configuración'
         WHEN linea ~ 'statement: ALTER SYSTEM'                               THEN 'Configuración'
         WHEN linea ~ 'statement: (GRANT|REVOKE|CREATE ROLE|ALTER ROLE|ALTER USER|DROP ROLE)' THEN 'Privilegios'
         WHEN linea ~ 'statement: (CREATE|ALTER|DROP|COMMENT)'                THEN 'Estructura'
         WHEN linea ~ 'statement: (INSERT|UPDATE|DELETE|TRUNCATE|COPY)'       THEN 'Datos'
         WHEN linea ~ 'AUDIT: OBJECT'                                         THEN 'Datos sensibles (pgaudit)'
         WHEN linea ~ 'ERROR:  permission denied|must be owner'               THEN 'Error de autorización'
         WHEN linea ~ '(starting PostgreSQL|shutting down|ready to accept)'   THEN 'Servicio'
       END AS tipo,
       mensaje, archivo, num
FROM l
WHERE ts_txt IS NOT NULL;

\echo '== Cronología de eventos auditables (sin desconexiones ni sesiones del DBA leyendo la bitácora) =='
SELECT to_char(momento, 'YYYY-MM-DD HH24:MI:SS.MS') AS hora_utc, usuario, cliente, tipo, left(mensaje, 90) AS que_ocurrio
FROM dba.cronologia
WHERE tipo IS NOT NULL
  AND NOT (tipo = 'Acceso exitoso' AND usuario = 'postgres')
ORDER BY momento, archivo, num;

\echo '== Resumen por tipo =='
SELECT tipo, count(*) AS eventos, min(momento) AS primero, max(momento) AS ultimo
FROM dba.cronologia WHERE tipo IS NOT NULL GROUP BY tipo ORDER BY eventos DESC;

-- Recuerda: el PRIMER cambio del RFC (práctica 02, paso 03) no tiene hora en esta
-- cronología. Se declara como HUECO DE EVIDENCIA, no se estima.
