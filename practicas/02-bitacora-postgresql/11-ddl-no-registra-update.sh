#!/usr/bin/env bash
# =====================================================================
# 02-bitacora-postgresql / 11-ddl-no-registra-update.sh
# Tema 3.2: "ddl no registra el UPDATE"
# Ejecutar: docker compose exec postgres bash /practicas/02-bitacora-postgresql/11-ddl-no-registra-update.sh
# =====================================================================

psql -U postgres -d comercial -Atc "SELECT 'log_statement actual: ' || current_setting('log_statement')"

echo "== Se repite el cambio de RFC desde la aplicación =="
psql "postgresql://app_ventas:Ventas_Practica_2026@127.0.0.1/comercial?application_name=app-ventas-web" \
     -c "UPDATE clientes SET rfc = 'GAMA780912XYZ' WHERE id = 3"

sleep 1
echo "== Últimas líneas de app_ventas en la bitácora =="
psql -U postgres -d comercial -c "
SELECT num, linea FROM dba.bitacora WHERE linea LIKE '%user=app_ventas%' ORDER BY num DESC LIMIT 4"

echo "Aparecen la conexión y la desconexión, pero NO el UPDATE."
