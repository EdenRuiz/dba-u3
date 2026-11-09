#!/usr/bin/env bash
# =====================================================================
# 05-mongodb-trazabilidad / 14-exportar-evidencias.sh
# Evidencia E6 del expediente: perfilador, bitácora y comparación de instantáneas
# Ejecutar: docker compose exec mongo bash /practicas/05-mongodb-trazabilidad/14-exportar-evidencias.sh
# =====================================================================

ADMIN="mongodb://admin:Admin_Practica_2026@127.0.0.1:27017/comercial?authSource=admin"
mkdir -p /evidencias/mongodb
cd /evidencias/mongodb || exit 1

mongosh "$ADMIN" --quiet --eval '
  printjson({ edicion_modulos: db.adminCommand({ buildInfo: 1 }).modules,
              version: db.version(),
              perfilador: db.getProfilingStatus() })' > E6-1-edicion-y-perfilador.json

mongosh "$ADMIN" --quiet --eval '
  db.system.profile.find({}, { _id: 0 }).sort({ ts: 1 }).forEach(d => print(EJSON.stringify(d)))' > E6-2-system-profile.jsonl

# La bitácora se exporta tal cual (JSON por línea). Revisa antes de compartir: puede contener datos de consultas.
mongosh "$ADMIN" --quiet --eval '
  db.adminCommand({ getLog: "global" }).log.forEach(l => print(l))' > E6-3-bitacora-mongod.jsonl

mongosh "$ADMIN" --quiet --eval '
  db.getSiblingDB("auditoria").instantaneas_privilegios.find({}, { _id: 0 }).sort({ momento: 1 })
    .forEach(d => print(EJSON.stringify(d)))' > E6-4-instantaneas-privilegios.jsonl

sha256sum E6-*.json* > SHA256SUMS
echo "Evidencias exportadas en evidencias/mongodb/:"
cat SHA256SUMS
