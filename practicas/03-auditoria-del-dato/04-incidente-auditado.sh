#!/usr/bin/env bash
# =====================================================================
# 03-auditoria-del-dato / 04-incidente-auditado.sh
# Tema 3.2: "El incidente auditado"
# Ejecutar: docker compose exec postgres bash /practicas/03-auditoria-del-dato/04-incidente-auditado.sh
# =====================================================================

echo "== La aplicación vuelve a cambiar el RFC de María García =="
psql "postgresql://app_ventas:Ventas_Practica_2026@127.0.0.1/comercial?application_name=app-ventas-web" \
     -c "UPDATE clientes SET rfc = 'GAMA780912ZZZ' WHERE id = 3"

echo "== Último evento de auditoría (vista expandida) =="
psql -U postgres -d comercial -x -c "
SELECT id_evento, momento, usuario_sesion, usuario_efectivo, aplicacion, ip_cliente, operacion, id_cliente
FROM auditoria.cambios_clientes ORDER BY id_evento DESC LIMIT 1"

cat <<'TXT'
Observa usuario_efectivo = postgres: dentro de una función SECURITY DEFINER, current_user
es el PROPIETARIO de la función. Si solo se registrara current_user, todos los cambios
parecerían hechos por postgres. Por eso se guarda también session_user.
TXT
