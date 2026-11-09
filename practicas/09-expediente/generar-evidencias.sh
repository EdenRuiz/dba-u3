#!/usr/bin/env bash
# =====================================================================
# 09-expediente / generar-evidencias.sh
# Exporta E1 a E5 del expediente de auditoría interna, con hash.
# (E6 se genera en MongoDB: 05-mongodb-trazabilidad/14-exportar-evidencias.sh)
#
# Ejecutar: docker compose exec postgres bash /practicas/09-expediente/generar-evidencias.sh
# Resultado: evidencias/expediente/ en tu repositorio
# =====================================================================

OUT=/evidencias/expediente
mkdir -p "$OUT"
cd "$OUT" || exit 1
PSQL="psql -U postgres -d comercial -X"

$PSQL --csv -c "
SELECT name, setting, source, pending_restart FROM pg_settings
WHERE name IN ('logging_collector','log_connections','log_disconnections','log_line_prefix',
               'log_statement','log_min_error_statement','shared_preload_libraries','pgaudit.log','pgaudit.role')
ORDER BY name" > E1-configuracion-registro.csv

$PSQL --csv -c "
SELECT grantee, table_schema, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE table_schema IN ('public','auditoria','gobierno') AND grantee <> 'postgres'
ORDER BY table_schema, table_name, grantee, privilege_type" > E2-privilegios-vigentes.csv

$PSQL --csv -c "
SELECT tgname, tgrelid::regclass AS tabla, tgenabled FROM pg_trigger
WHERE tgname = 'trg_auditoria_clientes'" > E3-disparador-auditoria.csv

# Solo METADATOS: la auditoría contiene datos personales
$PSQL --csv -c "
SELECT id_evento, momento, usuario_sesion, aplicacion, ip_cliente, operacion, id_cliente,
       (SELECT string_agg(k, ';') FROM jsonb_object_keys(COALESCE(valores_despues,'{}')) k
        WHERE valores_antes -> k IS DISTINCT FROM valores_despues -> k) AS campos_modificados
FROM auditoria.cambios_clientes ORDER BY id_evento" > E4-muestra-auditoria-metadatos.csv

# Bitácora completa (todos los archivos), sin contraseñas
$PSQL -At -c "
SELECT regexp_replace(linea, \$\$PASSWORD\s+'[^']*'\$\$, \$\$PASSWORD '<REDACTED>'\$\$, 'gi')
FROM dba.bitacora_historica ORDER BY modificado, archivo, num" > E5-bitacora.log

# Insumos adicionales para las secciones 4 y 7 del expediente (si existen)
$PSQL --csv -c "SELECT * FROM gobierno.catalogo ORDER BY id_catalogo" > anexo-catalogo.csv 2>/dev/null || rm -f anexo-catalogo.csv
$PSQL --csv -c "SELECT * FROM gobierno.hallazgos ORDER BY id_hallazgo" > anexo-hallazgos.csv 2>/dev/null || rm -f anexo-hallazgos.csv
$PSQL --csv -c "SELECT * FROM gobierno.solicitudes_cambio ORDER BY folio" > anexo-solicitudes-cambio.csv 2>/dev/null || rm -f anexo-solicitudes-cambio.csv

sha256sum E*.csv E*.log anexo-*.csv 2>/dev/null > SHA256SUMS

echo "Evidencias generadas en evidencias/expediente/:"
cat SHA256SUMS
echo
echo "¿Quedó alguna contraseña de práctica en la bitácora exportada?"
grep -cE "_Practica_2026" E5-bitacora.log || true
echo "Copia SHA256SUMS a OTRO lugar (por ejemplo, la descripción de tu Merge Request)."
