-- =====================================================================
-- 03-auditoria-del-dato / 02-funcion-disparador.sql
-- Tema 3.2: "La función de disparador" + "SECURITY DEFINER y search_path"
-- Sesión: ADMINISTRADOR
-- Fuente: documentación de PostgreSQL 16, "Trigger Functions", ejemplo 43.4
-- =====================================================================

CREATE OR REPLACE FUNCTION auditoria.registrar_cambio_cliente()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER                         -- se ejecuta con los privilegios del PROPIETARIO (postgres)
SET search_path = pg_catalog, public     -- evita que otro esquema "suplante" objetos
AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        INSERT INTO auditoria.cambios_clientes (operacion, id_cliente, valores_despues)
        VALUES (TG_OP, NEW.id, to_jsonb(NEW));
        RETURN NEW;
    ELSIF TG_OP = 'UPDATE' THEN
        INSERT INTO auditoria.cambios_clientes (operacion, id_cliente, valores_antes, valores_despues)
        VALUES (TG_OP, NEW.id, to_jsonb(OLD), to_jsonb(NEW));
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO auditoria.cambios_clientes (operacion, id_cliente, valores_antes)
        VALUES (TG_OP, OLD.id, to_jsonb(OLD));
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;

-- Nadie, salvo el propietario, puede invocar la función directamente
REVOKE ALL ON FUNCTION auditoria.registrar_cambio_cliente() FROM PUBLIC;

\df+ auditoria.registrar_cambio_cliente
