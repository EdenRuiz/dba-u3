#!/usr/bin/env bash
# =====================================================================
# 04-pgaudit-opcional / 04-generar-eventos.sh
# Ejecutar: docker compose exec postgres bash /practicas/04-pgaudit-opcional/04-generar-eventos.sh
# =====================================================================

APP="postgresql://app_ventas:Ventas_Practica_2026@127.0.0.1/comercial?application_name=app-ventas-web"

echo "== Lecturas y escrituras de la aplicación =="
psql "$APP" -c "SELECT nombre, rfc FROM clientes WHERE id = 3"           # lee rfc        -> SE AUDITA
psql "$APP" -c "SELECT * FROM clientes WHERE id = 4"                     # lee rfc (con *) -> SE AUDITA
psql "$APP" -c "SELECT nombre, ciudad FROM clientes WHERE id = 2"        # no toca rfc/teléfono -> NO
psql "$APP" -c "UPDATE clientes SET rfc = 'LOAA850315XXX' WHERE id = 1"  # escribe rfc    -> SE AUDITA
psql "$APP" -c "UPDATE clientes SET ciudad = 'Culiacán' WHERE id = 1"    # no toca rfc/teléfono -> NO

echo "== Cambio de privilegios del administrador =="
psql -U postgres -d comercial -c "GRANT SELECT ON clientes TO soporte_ana"

echo "Continúa con 05-leer-audit.sql"
