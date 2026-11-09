// =====================================================================
// 05-mongodb-trazabilidad / 01-edicion.js
// Tema: "Una limitación real que debes conocer"
//
// La auditoría nativa (--auditDestination) es exclusiva de MongoDB Enterprise
// y de Atlas (M10 o superior). NO existe en Community, la edición de la materia.
//
// load("/practicas/05-mongodb-trazabilidad/01-edicion.js")
// =====================================================================
(() => {
  const info = db.adminCommand({ buildInfo: 1 });
  print("== Versión ==");
  print(info.version);

  print("== Módulos (Community: [] · Enterprise: [ 'enterprise' ]) ==");
  printjson(info.modules);

  print("== ¿Con qué opciones arrancó mongod? (equivalente a SHOW config_file) ==");
  printjson(db.serverCmdLineOpts().parsed);

  print("== ¿Hay opción de auditoría? ==");
  const opciones = db.serverCmdLineOpts().parsed;
  print(opciones.auditLog ? "Sí: " + JSON.stringify(opciones.auditLog)
                          : "No hay evidencia con esta edición: auditLog no existe en Community.");
})();
