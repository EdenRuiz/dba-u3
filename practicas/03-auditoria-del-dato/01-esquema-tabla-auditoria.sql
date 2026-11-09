-- =====================================================================
-- 03-auditoria-del-dato / 01-esquema-tabla-auditoria.sql
-- Tema 3.2: "Diseñar el registro de auditoría" + "Esquema y tabla de auditoría"
-- Sesión: ADMINISTRADOR
-- =====================================================================

CREATE SCHEMA IF NOT EXISTS auditoria;
REVOKE ALL ON SCHEMA auditoria FROM PUBLIC;

CREATE TABLE IF NOT EXISTS auditoria.cambios_clientes (
    id_evento        BIGSERIAL PRIMARY KEY,
    momento          TIMESTAMPTZ NOT NULL DEFAULT now(),                      -- ¿Cuándo? (con zona horaria)
    usuario_sesion   TEXT        NOT NULL DEFAULT session_user,               -- ¿Quién provocó el cambio?
    usuario_efectivo TEXT        NOT NULL DEFAULT current_user,               -- Con qué privilegios se ejecutó
    aplicacion       TEXT        DEFAULT current_setting('application_name'), -- La declara el CLIENTE
    ip_cliente       INET        DEFAULT inet_client_addr(),                  -- ¿Desde dónde?
    operacion        TEXT        NOT NULL,                                    -- INSERT, UPDATE o DELETE
    id_cliente       BIGINT,
    valores_antes    JSONB,                                                   -- ¿Qué se perdió?
    valores_despues  JSONB                                                    -- ¿Qué se escribió?
);

COMMENT ON TABLE auditoria.cambios_clientes IS
  'Auditoría del dato de public.clientes. CONTIENE DATOS PERSONALES: requiere control de acceso y política de conservación propios.';

\d auditoria.cambios_clientes
