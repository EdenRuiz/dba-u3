-- =====================================================================
-- 08-gobierno-datos / 03-responsables-y-catalogo.sql
-- Tema 3.4: "Propietario, custodio y usuario" + "Catálogo mínimo"
-- Sesión: ADMINISTRADOR
-- =====================================================================

CREATE SCHEMA IF NOT EXISTS gobierno;
REVOKE ALL ON SCHEMA gobierno FROM PUBLIC;

\echo '== Propietario TÉCNICO de los objetos (NO es el propietario del dato) =='
SELECT n.nspname AS esquema, c.relname AS objeto, pg_get_userbyid(c.relowner) AS propietario_tecnico
FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE c.relkind = 'r' AND n.nspname IN ('public', 'auditoria', 'gobierno')
ORDER BY 1, 2;

-- Catálogo mínimo: ¿QUÉ datos existen y DÓNDE? Una fila por tabla o colección.
CREATE TABLE IF NOT EXISTS gobierno.catalogo (
    id_catalogo      TEXT PRIMARY KEY,
    conjunto         TEXT NOT NULL,
    motor            TEXT NOT NULL,
    ubicacion        TEXT NOT NULL,
    propietario      TEXT NOT NULL,          -- decide finalidad, acceso, corrección y eliminación
    custodio         TEXT NOT NULL,          -- opera y protege según esas decisiones
    usuarios         TEXT,                   -- quién lo usa y para qué
    clasificacion    TEXT NOT NULL CHECK (clasificacion IN ('Pública', 'Interna', 'Confidencial')),
    datos_personales BOOLEAN NOT NULL,
    finalidad        TEXT,
    conservacion     TEXT
);

INSERT INTO gobierno.catalogo VALUES
  ('CAT-01', 'Clientes',              'PostgreSQL 16',     'comercial.public.clientes',
   'Gerencia Comercial', 'DBA', 'app_ventas (ventas), soporte_ana (consulta)', 'Confidencial', true,
   'Facturación y contacto con clientes', 'Según POL-03'),
  ('CAT-02', 'Auditoría de clientes', 'PostgreSQL 16',     'comercial.auditoria.cambios_clientes',
   'Por definir', 'DBA', 'Auditoría interna', 'Confidencial', true,
   'Evidencia de cambios en clientes', 'Plazo a confirmar con el área jurídica'),
  ('CAT-03', 'Registro de cambios',   'PostgreSQL 16',     'comercial.gobierno.solicitudes_cambio',
   'Comité de cambios', 'DBA', 'Comité de cambios, auditoría', 'Interna', false,
   'Autorización de cambios en producción', 'Según POL-06'),
  ('CAT-04', 'Clientes (tienda)',     'MongoDB 7 Community','comercial.clientes',
   'Por definir', 'DBA', 'app_ventas (tienda en línea)', 'Confidencial', true,
   'Tienda en línea', 'Según POL-03'),
  ('CAT-05', 'Perfilado',             'MongoDB 7 Community','comercial.system.profile',
   'Por definir', 'DBA', 'DBA', 'Confidencial', true,
   'Diagnóstico de operaciones (desempeño)', 'No sirve para conservar: 1 MB, se sobrescribe')
ON CONFLICT (id_catalogo) DO NOTHING;

\echo '== Catálogo mínimo de la base comercial =='
SELECT id_catalogo, conjunto, motor, ubicacion, propietario, clasificacion, datos_personales
FROM gobierno.catalogo ORDER BY id_catalogo;

\echo '== Pendientes de gobierno: conjuntos sin propietario asignado =='
SELECT id_catalogo, conjunto FROM gobierno.catalogo WHERE propietario = 'Por definir';
-- CAT-02 y CAT-05 existen PARA la auditoría, pero CONTIENEN datos personales.
