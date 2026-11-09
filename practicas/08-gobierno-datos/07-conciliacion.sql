-- =====================================================================
-- 08-gobierno-datos / 07-conciliacion.sql
-- Tema 3.4: conciliar lo que OCURRIÓ (bitácora) con lo que estaba AUTORIZADO (registro)
-- Sesión: ADMINISTRADOR
-- Requisito: 06-registro-cambios.sql
--
-- POL-06 pide conciliar las sentencias CREATE, ALTER, DROP, GRANT y REVOKE.
-- (Las de las propias prácticas aparecerán "Por revisar": ese es justamente el hallazgo.)
-- =====================================================================

WITH sentencias AS (
    SELECT archivo, num,
           substring(linea FROM '^(\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\.\d{3} \w+)')::timestamptz AS momento,
           substring(linea FROM 'user=(\S*)')          AS usuario,
           substring(linea FROM 'statement: (.*)$')    AS sentencia
    FROM dba.bitacora_historica
    WHERE linea ~ 'statement: (CREATE|ALTER TABLE|ALTER ROLE|DROP|GRANT|REVOKE)'
)
SELECT to_char(s.momento, 'YYYY-MM-DD HH24:MI:SS') AS hora_utc,
       s.usuario,
       left(s.sentencia, 70)                       AS sentencia,
       sc.folio,
       CASE
         WHEN sc.folio IS NOT NULL                        THEN 'Autorizado'
         WHEN s.sentencia ~* 'DISABLE TRIGGER'            THEN 'HALLAZGO: auditoría desactivada'
         WHEN s.usuario <> 'postgres'                     THEN 'HALLAZGO: intento fuera del DBA'
         ELSE 'Por revisar: sin folio'
       END AS conciliacion
FROM sentencias s
LEFT JOIN gobierno.solicitudes_cambio sc
       ON s.sentencia ILIKE '%' || sc.sentencia_autorizada || '%'
      AND sc.aprobado_por IS NOT NULL
      AND sc.ambiente = 'produccion'
      AND s.momento BETWEEN sc.ventana_inicio AND sc.ventana_fin
ORDER BY s.momento, s.archivo, s.num;

\echo '== Resumen de la conciliación =='
WITH sentencias AS (
    SELECT substring(linea FROM '^(\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\.\d{3} \w+)')::timestamptz AS momento,
           substring(linea FROM 'statement: (.*)$') AS sentencia
    FROM dba.bitacora_historica
    WHERE linea ~ 'statement: (CREATE|ALTER TABLE|ALTER ROLE|DROP|GRANT|REVOKE)'
)
SELECT count(*) FILTER (WHERE sc.folio IS NOT NULL) AS autorizadas,
       count(*) FILTER (WHERE sc.folio IS NULL)     AS sin_folio,
       count(*)                                     AS total
FROM sentencias s
LEFT JOIN gobierno.solicitudes_cambio sc
       ON s.sentencia ILIKE '%' || sc.sentencia_autorizada || '%'
      AND sc.aprobado_por IS NOT NULL AND sc.ambiente = 'produccion'
      AND s.momento BETWEEN sc.ventana_inicio AND sc.ventana_fin;
