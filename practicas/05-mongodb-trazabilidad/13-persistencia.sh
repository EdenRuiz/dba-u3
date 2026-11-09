#!/usr/bin/env bash
# =====================================================================
# 05-mongodb-trazabilidad / 13-persistencia.sh
# Tema 3.2: "Límites del perfilador como evidencia" — no persiste al reiniciar
#
# Este script se ejecuta en TU TERMINAL (fuera de los contenedores),
# desde la carpeta raíz del repositorio:
#     bash practicas/05-mongodb-trazabilidad/13-persistencia.sh
# En Windows (PowerShell) ejecuta los mismos comandos uno por uno.
# =====================================================================

ADMIN="mongodb://admin:Admin_Practica_2026@127.0.0.1:27017/comercial?authSource=admin"
ESTADO='printjson(db.getProfilingStatus()); print("Eventos en getLog: " + db.adminCommand({ getLog: "global" }).log.length)'

echo "== Antes de reiniciar =="
docker compose exec -T mongo mongosh "$ADMIN" --quiet --eval "$ESTADO"

echo "== Reiniciando el servicio... =="
docker compose restart mongo
sleep 8

echo "== Después de reiniciar =="
docker compose exec -T mongo mongosh "$ADMIN" --quiet --eval "$ESTADO"

cat <<'TXT'
El nivel volvió a 0 y la memoria de getLog empezó de nuevo.

Para que el nivel sea PERMANENTE se usa operationProfiling en el archivo de configuración
de mongod (mongo/mongod.conf). Pruébalo:
    docker compose -f docker-compose.yml -f docker-compose.perfilador.yml up -d
    docker compose restart mongo
    (vuelve a consultar db.getProfilingStatus(): was = 1)
Para regresar a la configuración normal:
    docker compose up -d
TXT
