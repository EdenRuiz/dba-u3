-- =====================================================================
-- 06-conservacion-interpretacion / 03-interpretar-evento.sql
-- Actividad 5: elige eventos y responde ¿qué PRUEBA y qué NO prueba?
-- Sesión: ADMINISTRADOR
--
-- Uso:  \set tipo 'Acceso fallido'
--       \i /practicas/06-conservacion-interpretacion/03-interpretar-evento.sql
-- =====================================================================

\if :{?tipo}
\else
  \set tipo 'Datos'
\endif

\echo '== Eventos del tipo:' :'tipo' '=='
\x on
SELECT momento, pid, usuario, cliente, aplicacion, tipo, mensaje
FROM dba.cronologia
WHERE tipo = :'tipo'
ORDER BY momento DESC
LIMIT 3;
\x off

\echo '== Todas las líneas de esa misma sesión (mismo PID) para el evento más reciente =='
SELECT to_char(c.momento, 'HH24:MI:SS.MS') AS hora, c.tipo, left(c.mensaje, 100) AS mensaje
FROM dba.cronologia c
JOIN (SELECT pid, archivo FROM dba.cronologia WHERE tipo = :'tipo' ORDER BY momento DESC LIMIT 1) e
  ON e.pid = c.pid AND e.archivo = c.archivo
ORDER BY c.num;

-- Tipos disponibles: 'Acceso fallido', 'Acceso exitoso', 'Configuración', 'Privilegios',
-- 'Estructura', 'Datos', 'Datos sensibles (pgaudit)', 'Error de autorización', 'Servicio'
