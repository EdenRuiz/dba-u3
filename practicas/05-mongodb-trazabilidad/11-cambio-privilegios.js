// =====================================================================
// 05-mongodb-trazabilidad / 11-cambio-privilegios.js
// Tema 3.1: "Cambios de privilegios: el límite más importante"
//
// load("/practicas/05-mongodb-trazabilidad/11-cambio-privilegios.js")
// =====================================================================
(() => {
  load("/practicas/05-mongodb-trazabilidad/00-bitacora.js");
  const comercial = db.getSiblingDB("comercial");
  const desde = new Date(Date.now() - 1000);

  print("== Se otorga dbAdmin a app_ventas ==");
  comercial.grantRolesToUser("app_ventas", [{ role: "dbAdmin", db: "comercial" }]);
  printjson(comercial.getUser("app_ventas").roles);

  print("== ¿Quedó evidencia del cambio? ==");
  const enProfile = comercial.system.profile.countDocuments({
    $or: [{ "command.grantRolesToUser": { $exists: true } }, { op: "command", "command.grantRolesToUser": "app_ventas" }]
  });
  print("En system.profile: " + enProfile);

  const nuevos = bitacora().filter(e => new Date(e.t.$date) >= desde);
  const enLog = nuevos.filter(e => /grantRoles|dbAdmin/i.test(JSON.stringify(e)));
  print("En la bitácora de mongod: " + enLog.length);
  enLog.forEach(printjson);

  print("");
  print("Si ambos son 0: con MongoDB Community NO hay evidencia de quién otorgó el privilegio.");
  print("Toma otra instantánea (10) y compáralas (12).");
})();
