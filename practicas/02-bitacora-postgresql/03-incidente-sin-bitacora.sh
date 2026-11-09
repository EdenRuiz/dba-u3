#!/usr/bin/env bash
# =====================================================================
# 02-bitacora-postgresql / 03-incidente-sin-bitacora.sh
# Tema 3.2: "El incidente sin bitácora"
# Ejecutar: docker compose exec postgres bash /practicas/02-bitacora-postgresql/03-incidente-sin-bitacora.sh
#   (o desde psql:  \! bash /practicas/02-bitacora-postgresql/03-incidente-sin-bitacora.sh)
# =====================================================================

echo "== La aplicación cambia el RFC de María García (id = 3) =="
psql "postgresql://app_ventas:Ventas_Practica_2026@127.0.0.1/comercial?application_name=app-ventas-web" \
     -c "UPDATE clientes SET rfc = 'GAMA780912XXX' WHERE id = 3"

echo "== Buscamos evidencia en la bitácora =="
psql -U postgres -d comercial \
     -c "SELECT linea FROM dba.bitacora WHERE linea ILIKE '%update%' OR linea LIKE '%app_ventas%'"

echo "Si el resultado es (0 rows): no hay forma de demostrar quién hizo el cambio."
