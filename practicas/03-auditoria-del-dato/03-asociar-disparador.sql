-- =====================================================================
-- 03-auditoria-del-dato / 03-asociar-disparador.sql
-- Tema 3.2: "Asociar el disparador"
--   AFTER        -> registra lo que efectivamente ocurrió
--   FOR EACH ROW -> una fila de auditoría por registro afectado
-- Sesión: ADMINISTRADOR
-- =====================================================================

DROP TRIGGER IF EXISTS trg_auditoria_clientes ON clientes;

CREATE TRIGGER trg_auditoria_clientes
AFTER INSERT OR UPDATE OR DELETE ON clientes
FOR EACH ROW EXECUTE FUNCTION auditoria.registrar_cambio_cliente();

\echo '== Disparador habilitado (tgenabled = O significa "origin": activo) =='
SELECT tgname, tgenabled, tgrelid::regclass AS tabla
FROM pg_trigger WHERE tgname = 'trg_auditoria_clientes';
