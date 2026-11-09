#!/usr/bin/env bash
# =====================================================================
# 03-auditoria-del-dato / 07-intentar-borrar-evidencia.sh
# Tema 3.2: "Intentar borrar la evidencia" + "Un mecanismo audita al otro"
# Ejecutar: docker compose exec postgres bash /practicas/03-auditoria-del-dato/07-intentar-borrar-evidencia.sh
# =====================================================================

APP="postgresql://app_ventas:Ventas_Practica_2026@127.0.0.1/comercial?application_name=app-ventas-web"

echo "== 1. La APLICACIÓN intenta borrar la auditoría =="
psql "$APP" -c "DELETE FROM auditoria.cambios_clientes"

echo "== 2. La APLICACIÓN intenta desactivar el disparador =="
psql "$APP" -c "ALTER TABLE clientes DISABLE TRIGGER trg_auditoria_clientes"

echo "== 3. El ADMINISTRADOR desactiva, cambia y reactiva =="
psql -U postgres -d comercial \
     -c "ALTER TABLE clientes DISABLE TRIGGER trg_auditoria_clientes" \
     -c "UPDATE clientes SET rfc = 'GAMA780912GHI' WHERE id = 3" \
     -c "ALTER TABLE clientes ENABLE TRIGGER trg_auditoria_clientes"

sleep 1
echo
echo "== ¿La TABLA DE AUDITORÍA registró el RFC GAMA780912GHI? =="
psql -U postgres -d comercial -c "
SELECT count(*) AS eventos_con_GHI FROM auditoria.cambios_clientes
WHERE valores_despues ->> 'rfc' = 'GAMA780912GHI'"

echo "== ¿La BITÁCORA lo registró? (incluido el intento fallido de la aplicación) =="
psql -U postgres -d comercial -c "
SELECT num, regexp_replace(linea, '^\S+ (\S+) \S+ \[\d+\] ', '\1 ') AS linea
FROM dba.bitacora
WHERE linea ~ '(statement|STATEMENT|ERROR):'
  AND linea ~ '(ABLE TRIGGER trg_auditoria|GAMA780912GHI|DELETE FROM auditoria|denied for schema auditoria|must be owner)'
ORDER BY num"

cat <<'TXT'
La tabla de auditoría la desactiva el propietario de la tabla.
La bitácora del servidor registra que se desactivó... y la altera quien controla el servidor.
Ningún mecanismo DENTRO del servidor protege contra un administrador con control total:
por eso las bitácoras se envían a otro sistema y se separan funciones (Unidad 2).
TXT
