#!/usr/bin/env bash
# =====================================================================
# 02-bitacora-postgresql / 07-corregir-pg-hba.sh
# Tema 3.1 + Unidad 2 (hardening): quitar 'trust' de las conexiones TCP locales
# Ejecutar: docker compose exec postgres bash /practicas/02-bitacora-postgresql/07-corregir-pg-hba.sh
#
# Se pregunta al MOTOR dónde está el archivo (SHOW hba_file), en lugar de
# suponer la ruta. La regla 'local' (socket) se deja en trust para que el
# administrador siga entrando con "psql -U postgres" dentro del contenedor.
# =====================================================================

HBA=$(psql -U postgres -d comercial -Atc "SHOW hba_file")
echo "Archivo de reglas: $HBA"

cp "$HBA" "$HBA.respaldo-$(date +%Y%m%d%H%M%S)"

# Reemplaza 'trust' por 'scram-sha-256' solo en las reglas host de 127.0.0.1/32 y ::1/128
sed -i -E 's#^(host[[:space:]]+all[[:space:]]+all[[:space:]]+(127\.0\.0\.1/32|::1/128)[[:space:]]+)trust#\1scram-sha-256#' "$HBA"
chown postgres:postgres "$HBA" 2>/dev/null || true

psql -U postgres -d comercial -c "SELECT pg_reload_conf()" >/dev/null
sleep 1

echo "== Reglas después del cambio =="
psql -U postgres -d comercial \
     -c "SELECT line_number, type, address, auth_method, error FROM pg_hba_file_rules WHERE database = '{all}' ORDER BY line_number"
