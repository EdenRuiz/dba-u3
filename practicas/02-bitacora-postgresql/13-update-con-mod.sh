#!/usr/bin/env bash
# =====================================================================
# 02-bitacora-postgresql / 13-update-con-mod.sh
# Tema 3.2: con 'mod' ya se ve quién, cuándo, desde dónde, con qué app y qué sentencia
# Ejecutar: docker compose exec postgres bash /practicas/02-bitacora-postgresql/13-update-con-mod.sh
# =====================================================================

psql "postgresql://app_ventas:Ventas_Practica_2026@127.0.0.1/comercial?application_name=app-ventas-web" \
     -c "UPDATE clientes SET telefono = '6679990000' WHERE id = 3"

sleep 1
psql -U postgres -d comercial -c "
SELECT num, linea FROM dba.bitacora WHERE linea LIKE '%statement: UPDATE clientes SET telefono%' ORDER BY num DESC LIMIT 1"

cat <<'TXT'
Ahora sí: QUIÉN (user=), CUÁNDO (%m), DESDE DÓNDE (client=), CON QUÉ APLICACIÓN (app=) y QUÉ SENTENCIA.

Lo que la bitácora TODAVÍA no muestra:
  1. El valor anterior del teléfono       -> práctica 03 (tabla de auditoría con disparador)
  2. Las lecturas (SELECT) del RFC        -> práctica 04 (pgaudit)
  3. La PERSONA detrás de app_ventas      -> gestión de credenciales (Unidad 2)
TXT
