-- =====================================================================
-- 08-gobierno-datos / 06-registro-cambios.sql
-- Tema 3.4: "Registro de cambios" (evidencia de POL-06)
-- Sesión: ADMINISTRADOR
-- =====================================================================

CREATE SCHEMA IF NOT EXISTS gobierno;
REVOKE ALL ON SCHEMA gobierno FROM PUBLIC;

CREATE TABLE IF NOT EXISTS gobierno.solicitudes_cambio (
    folio                TEXT PRIMARY KEY,
    descripcion          TEXT NOT NULL,
    solicitado_por       TEXT NOT NULL,
    aprobado_por         TEXT,
    ambiente             TEXT NOT NULL CHECK (ambiente IN ('desarrollo', 'pruebas', 'produccion')),
    fecha_aprobacion     TIMESTAMPTZ,
    ventana_inicio       TIMESTAMPTZ,
    ventana_fin          TIMESTAMPTZ,
    -- Extensión para conciliar automáticamente: texto que debe aparecer en la bitácora
    sentencia_autorizada TEXT
);

-- Solicitud APROBADA, con ventana vigente ahora mismo
INSERT INTO gobierno.solicitudes_cambio VALUES
  ('CAM-2026-014', 'Agregar canal de alta de clientes para reportes de ventas',
   'Gerencia Comercial', 'Comité de cambios', 'produccion',
   now() - interval '1 day', now() - interval '10 minutes', now() + interval '2 hours',
   'ALTER TABLE clientes ADD COLUMN canal_alta')
ON CONFLICT (folio) DO NOTHING;

-- Solicitud registrada pero NO aprobada
INSERT INTO gobierno.solicitudes_cambio VALUES
  ('CAM-2026-015', 'Permitir a soporte modificar teléfonos',
   'Soporte', NULL, 'produccion', NULL, NULL, NULL,
   'GRANT UPDATE ON clientes TO soporte_ana')
ON CONFLICT (folio) DO NOTHING;

-- El DBA ejecuta el cambio autorizado, dentro de la ventana y TAL COMO FUE APROBADO.
-- (Si repites este archivo, el ALTER dará "already exists": es normal.)
ALTER TABLE clientes ADD COLUMN canal_alta VARCHAR(20);
COMMENT ON COLUMN clientes.canal_alta IS 'Canal por el que se dio de alta el cliente. Folio CAM-2026-014.';

SELECT folio, aprobado_por, ambiente, ventana_inicio, ventana_fin FROM gobierno.solicitudes_cambio ORDER BY folio;
