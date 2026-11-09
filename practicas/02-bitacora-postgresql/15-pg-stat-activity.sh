#!/usr/bin/env bash
# =====================================================================
# 02-bitacora-postgresql / 15-pg-stat-activity.sh
# Tema 3.2: "pg_stat_activity" — la fotografía de lo que ocurre AHORA
# Ejecutar: docker compose exec postgres bash /practicas/02-bitacora-postgresql/15-pg-stat-activity.sh
# =====================================================================

echo "== Se abre en segundo plano una sesión larga de soporte_ana (30 s) =="
psql "postgresql://soporte_ana:Soporte_Practica_2026@127.0.0.1/comercial?application_name=reporte-mensual" \
     -c "SELECT pg_sleep(30)" >/dev/null 2>&1 &
BG=$!
sleep 2

echo "== Sesiones de cliente en este momento =="
psql -U postgres -d comercial -c "
SELECT pid, usename, application_name, client_addr, state, left(query, 30) AS query
FROM pg_stat_activity WHERE backend_type = 'client backend'"

PID=$(psql -U postgres -d comercial -Atc "SELECT pid FROM pg_stat_activity WHERE application_name = 'reporte-mensual' LIMIT 1")
echo "== El PID $PID relaciona ambas fuentes: estas son sus líneas en la bitácora =="
psql -U postgres -d comercial -c "SELECT num, linea FROM dba.bitacora WHERE linea LIKE '%[$PID]%' ORDER BY num"

echo "== Se termina la sesión larga =="
psql -U postgres -d comercial -Atc "SELECT pg_terminate_backend($PID)" >/dev/null
wait $BG 2>/dev/null
psql -U postgres -d comercial -c "SELECT count(*) AS sesiones_reporte_mensual FROM pg_stat_activity WHERE application_name = 'reporte-mensual'"
echo "La fila desapareció de pg_stat_activity; en la bitácora la sesión sigue registrada."
