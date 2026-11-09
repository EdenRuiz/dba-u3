-- =====================================================================
-- 00-servidor.sql  (se ejecuta UNA vez, al crear el volumen)
--
-- Enciende el colector de bitácora para que el propio servidor escriba
-- sus archivos en log_directory (por defecto: log/ dentro del directorio
-- de datos). Requiere reinicio: el contenedor reinicia PostgreSQL al
-- terminar los scripts de inicialización, así que ya arranca encendido.
--
-- Todo lo demás (log_connections, log_statement, log_line_prefix...)
-- se queda con su valor POR DEFECTO a propósito: la práctica 02 parte
-- de un servidor que no registra nada útil.
-- =====================================================================

ALTER SYSTEM SET logging_collector = on;
