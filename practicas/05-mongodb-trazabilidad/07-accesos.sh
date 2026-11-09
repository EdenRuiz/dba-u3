#!/usr/bin/env bash
# =====================================================================
# 05-mongodb-trazabilidad / 07-accesos.sh
# Tema 3.1: accesos exitosos y fallidos en MongoDB
# Ejecutar: docker compose exec mongo bash /practicas/05-mongodb-trazabilidad/07-accesos.sh
# =====================================================================

echo "== 1. Contraseña incorrecta =="
mongosh "mongodb://app_ventas:incorrecta@127.0.0.1:27017/comercial" --quiet --eval 'db.runCommand({ ping: 1 })'

echo "== 2. Usuario inexistente =="
mongosh "mongodb://usuario_inexistente:x@127.0.0.1:27017/comercial" --quiet --eval 'db.runCommand({ ping: 1 })'

echo "== 3. Acceso exitoso de la aplicación =="
mongosh "mongodb://app_ventas:Ventas_Practica_2026@127.0.0.1:27017/comercial?appName=app-ventas-web" --quiet \
  --eval 'printjson(db.runCommand({ ping: 1 }))'

echo
echo "Continúa con: load(\"/practicas/05-mongodb-trazabilidad/08-bitacora-accesos.js\")"
