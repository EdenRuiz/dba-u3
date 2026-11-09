#!/usr/bin/env bash
# =====================================================================
# 05-mongodb-trazabilidad / 02-incidente-sin-perfilado.sh
# Tema 3.2: "El incidente sin perfilado"
# Ejecutar: docker compose exec mongo bash /practicas/05-mongodb-trazabilidad/02-incidente-sin-perfilado.sh
#
# OJO: el código de --eval va entre COMILLAS SIMPLES. Con comillas dobles,
# la terminal interpretaría $set como una variable vacía.
# =====================================================================

ADMIN="mongodb://admin:Admin_Practica_2026@127.0.0.1:27017/comercial?authSource=admin"
APP="mongodb://app_ventas:Ventas_Practica_2026@127.0.0.1:27017/comercial?appName=app-ventas-web"

echo "== Estado del perfilador =="
mongosh "$ADMIN" --quiet --eval 'printjson(db.getProfilingStatus())'

echo "== La aplicación cambia el RFC de María García =="
mongosh "$APP" --quiet --eval 'printjson(db.clientes.updateOne({ _id: 3 }, { $set: { rfc: "GAMA780912XXX" } }))'

echo "== Buscamos evidencia =="
mongosh "$ADMIN" --quiet --eval '
  print("Documentos en system.profile: " + db.system.profile.countDocuments());
  const log = db.adminCommand({ getLog: "global" }).log.map(l => JSON.parse(l));
  const deApp = log.filter(e => JSON.stringify(e.attr || {}).includes("app_ventas"));
  print("Eventos de mongod que mencionan app_ventas: " + deApp.length);
  deApp.slice(-3).forEach(e => printjson({ t: e.t, c: e.c, ctx: e.ctx, msg: e.msg }));
  const conUpdate = log.filter(e => JSON.stringify(e).includes("GAMA780912XXX"));
  print("Eventos que contienen el nuevo RFC: " + conUpdate.length);
'
echo "Solo aparece la AUTENTICACIÓN de app_ventas, no la operación."
