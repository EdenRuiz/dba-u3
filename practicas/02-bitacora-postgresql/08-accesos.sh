#!/usr/bin/env bash
# =====================================================================
# 02-bitacora-postgresql / 08-accesos.sh
# Tema 3.1 / 3.2: "Accesos en la bitácora" y "Leer una línea campo por campo"
# Requisito: pasos 04 (log_connections) y 07 (sin trust)
# Ejecutar: docker compose exec postgres bash /practicas/02-bitacora-postgresql/08-accesos.sh
# =====================================================================

echo "== 1. Contraseña incorrecta =="
psql "postgresql://app_ventas:incorrecta@127.0.0.1/comercial" -c "SELECT 1"

echo "== 2. Rol inexistente =="
psql "postgresql://usuario_inexistente:x@127.0.0.1/comercial" -c "SELECT 1"

echo "== 3. Acceso exitoso de la aplicación =="
psql "postgresql://app_ventas:Ventas_Practica_2026@127.0.0.1/comercial?application_name=app-ventas-web" -c "SELECT 1"

sleep 1
echo
echo "== Lo que registró el SERVIDOR =="
psql -U postgres -d comercial -c "
SELECT num, linea FROM dba.bitacora
WHERE linea ~ '(authentication failed|does not exist|Connection matched|connection authenticated|connection authorized|disconnection)'
  AND linea !~ 'user=postgres'
ORDER BY num DESC LIMIT 12"

echo "El cliente recibió el MISMO mensaje en los fallos 1 y 2. Solo el servidor sabe que el rol no existe (DETAIL)."
