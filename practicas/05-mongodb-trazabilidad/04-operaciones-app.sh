#!/usr/bin/env bash
# =====================================================================
# 05-mongodb-trazabilidad / 04-operaciones-app.sh
# Operaciones de la aplicación para observar en system.profile
# Ejecutar: docker compose exec mongo bash /practicas/05-mongodb-trazabilidad/04-operaciones-app.sh
# =====================================================================

APP="mongodb://app_ventas:Ventas_Practica_2026@127.0.0.1:27017/comercial?appName=app-ventas-web"

mongosh "$APP" --quiet --eval '
  print("-- consulta del RFC");
  printjson(db.clientes.findOne({ _id: 3 }, { nombre: 1, rfc: 1 }));

  print("-- actualización del RFC");
  printjson(db.clientes.updateOne({ _id: 3 }, { $set: { rfc: "GAMA780912XYZ" } }));

  print("-- alta y baja de un cliente");
  printjson(db.clientes.insertOne({ _id: 6, nombre: "Rubén Pérez", correo: "ruben.perez@example.test", rfc: "RUPE950101AAA" }));
  printjson(db.clientes.deleteOne({ _id: 6 }));
'
echo "Continúa con: load(\"/practicas/05-mongodb-trazabilidad/05-leer-system-profile.js\")"
