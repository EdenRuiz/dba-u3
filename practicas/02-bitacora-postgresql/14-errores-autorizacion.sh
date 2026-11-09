#!/usr/bin/env bash
# =====================================================================
# 02-bitacora-postgresql / 14-errores-autorizacion.sh
# Tema 3.1: "Errores de autorización" (log_min_error_statement = error)
# Ejecutar: docker compose exec postgres bash /practicas/02-bitacora-postgresql/14-errores-autorizacion.sh
# =====================================================================

echo "== soporte_ana intenta borrar un cliente (no tiene DELETE) =="
psql "postgresql://soporte_ana:Soporte_Practica_2026@127.0.0.1/comercial" -c "DELETE FROM clientes WHERE id = 5"

echo "== El administrador intenta eliminar el rol soporte_ana (aún tiene privilegios) =="
psql -U postgres -d comercial -c "DROP ROLE soporte_ana"

sleep 1
echo "== Bitácora: ERROR + DETAIL + STATEMENT =="
psql -U postgres -d comercial -c "
SELECT num, linea FROM dba.bitacora
WHERE linea ~ '(ERROR|DETAIL|STATEMENT):' AND linea ~ '(soporte_ana|clientes)'
ORDER BY num DESC LIMIT 6"

psql -U postgres -d comercial -Atc "SELECT 'log_min_error_statement = ' || current_setting('log_min_error_statement')"
echo "La sentencia que falló se registra AUNQUE log_statement no la incluya. Un intento rechazado también es evidencia."
