-- =====================================================================
-- 08-gobierno-datos / 04-diccionario.sql
-- Tema 3.4: "Diccionario dentro del motor" (COMMENT + information_schema)
-- Sesión: ADMINISTRADOR
-- =====================================================================

COMMENT ON TABLE  clientes          IS 'Clientes de Comercializadora Norte. Propietario: Gerencia Comercial. Custodio: DBA. Catálogo: CAT-01.';
COMMENT ON COLUMN clientes.id       IS 'Identificador interno del cliente. Generado por el sistema.';
COMMENT ON COLUMN clientes.nombre   IS 'Nombre completo. Dato personal identificador directo.';
COMMENT ON COLUMN clientes.correo   IS 'Correo de contacto. Dato personal. Uso: notificaciones al cliente.';
COMMENT ON COLUMN clientes.rfc      IS 'RFC del cliente. Dato personal. Uso: facturación. Cambios auditados en auditoria.cambios_clientes.';
COMMENT ON COLUMN clientes.telefono IS 'Teléfono de contacto. Dato personal. Lecturas auditadas con pgaudit (si está activo).';
COMMENT ON COLUMN clientes.ciudad   IS 'Ciudad de residencia. Dato personal no sensible.';

-- Las columnas agregadas durante las prácticas pueden no existir si saltaste pasos
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM information_schema.columns
             WHERE table_schema = 'public' AND table_name = 'clientes' AND column_name = 'segmento') THEN
    EXECUTE $c$COMMENT ON COLUMN clientes.segmento IS 'Segmento comercial. Agregada en la práctica 02 (sin folio de cambio).'$c$;
  END IF;
  IF EXISTS (SELECT 1 FROM information_schema.columns
             WHERE table_schema = 'public' AND table_name = 'clientes' AND column_name = 'canal_alta') THEN
    EXECUTE $c$COMMENT ON COLUMN clientes.canal_alta IS 'Canal por el que se dio de alta el cliente. Folio CAM-2026-014.'$c$;
  END IF;
END $$;

\echo '== Diccionario operativo de public.clientes =='
SELECT c.column_name              AS columna,
       c.data_type                AS tipo,
       c.character_maximum_length AS longitud,
       c.is_nullable              AS acepta_nulos,
       c.column_default           AS por_defecto,
       col_description('public.clientes'::regclass, c.ordinal_position) AS descripcion
FROM information_schema.columns c
WHERE c.table_schema = 'public' AND c.table_name = 'clientes'
ORDER BY c.ordinal_position;

\echo '== Columnas SIN descripción (pendientes del diccionario) =='
SELECT c.column_name
FROM information_schema.columns c
WHERE c.table_schema = 'public' AND c.table_name = 'clientes'
  AND col_description('public.clientes'::regclass, c.ordinal_position) IS NULL;
