#!/usr/bin/env bash
# =====================================================================
# 02-bitacora-postgresql / 16-exportar-bitacora.sh
# Tema 3.2: "Exportar y proteger la bitácora"
# Ejecutar: docker compose exec postgres bash /practicas/02-bitacora-postgresql/16-exportar-bitacora.sh
# El archivo aparece en la carpeta evidencias/ de tu repositorio.
# =====================================================================

mkdir -p /evidencias

# -A sin alineación, -t sin encabezados.
# regexp_replace retira CUALQUIER contraseña escrita en una sentencia
# (PASSWORD '...') ANTES de que el texto salga del servidor.
psql -U postgres -d comercial -At -c "
SELECT regexp_replace(pg_read_file(pg_current_logfile()),
                      \$\$PASSWORD\s+'[^']*'\$\$, \$\$PASSWORD '<REDACTED>'\$\$, 'gi')" \
  > /evidencias/bitacora.log

cd /evidencias
sha256sum bitacora.log > bitacora.log.sha256

echo "Exportado: evidencias/bitacora.log ($(wc -l < bitacora.log) líneas)"
echo "Huella SHA-256 (guárdala en OTRO lugar):"
cat bitacora.log.sha256
echo
echo "¿Quedó algún secreto?"
grep -c "Temporal_Practica_2026" bitacora.log || true

# En tu equipo puedes recalcular la huella:
#   Linux:   sha256sum evidencias/bitacora.log
#   macOS:   shasum -a 256 evidencias/bitacora.log
#   Windows: Get-FileHash evidencias/bitacora.log -Algorithm SHA256
