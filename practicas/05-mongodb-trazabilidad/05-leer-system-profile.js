// =====================================================================
// 05-mongodb-trazabilidad / 05-leer-system-profile.js
// Tema 3.2: "Interpretar system.profile"
//
// load("/practicas/05-mongodb-trazabilidad/05-leer-system-profile.js")
// =====================================================================
(() => {
  const comercial = db.getSiblingDB("comercial");

  print("== Operaciones registradas sobre comercial.clientes (más reciente primero) ==");
  comercial.system.profile
    .find({ ns: "comercial.clientes" },
          { _id: 0, op: 1, ns: 1, command: 1, docsExamined: 1, nModified: 1, ndeleted: 1,
            ninserted: 1, ts: 1, client: 1, appName: 1, user: 1 })
    .sort({ ts: -1 })
    .limit(8)
    .forEach(printjson);

  print("== Resumen: quién, qué, cuándo, desde dónde ==");
  comercial.system.profile.aggregate([
    { $match: { ns: "comercial.clientes" } },
    { $group: { _id: { user: "$user", appName: "$appName", op: "$op" }, total: { $sum: 1 }, ultima: { $max: "$ts" } } },
    { $sort: { ultima: -1 } }
  ]).forEach(printjson);

  print("");
  print("Preguntas: ¿aparece el VALOR ANTERIOR del RFC? ¿los datos del documento eliminado?");
  print("¿Qué datos personales quedan expuestos en los filtros (command.q / command.filter)?");
})();
