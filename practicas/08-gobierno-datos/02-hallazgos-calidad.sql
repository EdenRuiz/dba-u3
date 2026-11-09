-- =====================================================================
-- 08-gobierno-datos / 02-hallazgos-calidad.sql
-- Tema 3.4: registrar el hallazgo y escalarlo al PROPIETARIO
-- Sesión: ADMINISTRADOR
-- =====================================================================

CREATE SCHEMA IF NOT EXISTS gobierno;
REVOKE ALL ON SCHEMA gobierno FROM PUBLIC;

CREATE TABLE IF NOT EXISTS gobierno.hallazgos (
    id_hallazgo   TEXT PRIMARY KEY,
    detectado     TIMESTAMPTZ NOT NULL DEFAULT now(),
    detectado_por TEXT        NOT NULL DEFAULT session_user,
    conjunto      TEXT        NOT NULL,              -- ID del catálogo (CAT-01...)
    descripcion   TEXT        NOT NULL,
    severidad     TEXT        NOT NULL CHECK (severidad IN ('baja', 'media', 'alta')),
    escalado_a    TEXT        NOT NULL,              -- el PROPIETARIO del dato
    decision      TEXT,                              -- la llena el propietario
    estado        TEXT        NOT NULL DEFAULT 'abierto' CHECK (estado IN ('abierto', 'decidido', 'cerrado'))
);

INSERT INTO gobierno.hallazgos (id_hallazgo, conjunto, descripcion, severidad, escalado_a) VALUES
  ('HAL-01', 'CAT-01', 'Clientes 1 y 7 comparten correo (ana.lopez@example.test) y nombre: posible duplicado', 'media', 'Gerencia Comercial'),
  ('HAL-02', 'CAT-01', 'Cliente 7 con RFC de 12 caracteres (LOAA850315AB): formato inválido para persona física', 'media', 'Gerencia Comercial'),
  ('HAL-03', 'CAT-01', 'Cliente 8 sin RFC: no puede facturarse', 'alta', 'Gerencia Comercial'),
  ('HAL-04', 'CAT-01', 'RFC del cliente 3 modificado varias veces; un cambio se hizo con el disparador de auditoría desactivado', 'alta', 'Gerencia Comercial')
ON CONFLICT (id_hallazgo) DO NOTHING;

SELECT id_hallazgo, severidad, escalado_a, estado, descripcion FROM gobierno.hallazgos ORDER BY id_hallazgo;
