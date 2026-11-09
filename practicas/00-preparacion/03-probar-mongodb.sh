#!/usr/bin/env bash
# =====================================================================
# 00-preparacion / 03-probar-mongodb.sh
# Ejecutar:  docker compose exec mongo bash /practicas/00-preparacion/03-probar-mongodb.sh
# =====================================================================

echo "== Sesión de administrador (usuario definido en la base admin) =="
mongosh "mongodb://admin:Admin_Practica_2026@127.0.0.1:27017/comercial?authSource=admin" --quiet \
  --eval 'printjson({ version: db.version(), clientes: db.clientes.countDocuments() })'

echo "== Sesión como la aplicación =="
mongosh "mongodb://app_ventas:Ventas_Practica_2026@127.0.0.1:27017/comercial?appName=app-ventas-web" --quiet \
  --eval 'printjson(db.runCommand({ connectionStatus: 1 }).authInfo.authenticatedUsers)'
