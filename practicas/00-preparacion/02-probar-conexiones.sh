#!/usr/bin/env bash
# =====================================================================
# 00-preparacion / 02-probar-conexiones.sh
# Tema: "Dos tipos de sesión con psql" y "La cadena de conexión"
# Ejecutar:  docker compose exec postgres bash /practicas/00-preparacion/02-probar-conexiones.sh
# =====================================================================

echo "== Sesión por RED como la aplicación (app_ventas) =="
psql "postgresql://app_ventas:Ventas_Practica_2026@127.0.0.1/comercial?application_name=app-ventas-web" \
     -c "SELECT current_user AS rol, current_setting('application_name') AS aplicacion, inet_client_addr() AS ip_cliente"

echo "== Sesión por RED como soporte_ana =="
psql "postgresql://soporte_ana:Soporte_Practica_2026@127.0.0.1/comercial?application_name=consola-soporte" \
     -c "SELECT current_user AS rol, count(*) AS clientes_visibles FROM clientes"

echo "== Sesión de ADMINISTRADOR por el socket local (sin IP) =="
psql -U postgres -d comercial -c "SELECT current_user AS rol, inet_client_addr() AS ip_cliente"

echo
echo "Nota: inet_client_addr() vacío = conexión por el socket local (en la bitácora: client=[local])."
