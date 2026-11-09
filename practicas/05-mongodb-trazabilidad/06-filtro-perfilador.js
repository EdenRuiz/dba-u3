// =====================================================================
// 05-mongodb-trazabilidad / 06-filtro-perfilador.js
// Tema 3.2: "Reducir volumen con un filtro" + "Límites del perfilador"
//
// load("/practicas/05-mongodb-trazabilidad/06-filtro-perfilador.js")
// =====================================================================
(() => {
  const comercial = db.getSiblingDB("comercial");

  // Exporta ANTES lo que necesites: drop() elimina la evidencia
  const respaldo = comercial.system.profile.find({}, { _id: 0 }).toArray();
  print("Documentos que se van a descartar de system.profile: " + respaldo.length);

  comercial.setProfilingLevel(0);
  comercial.system.profile.drop();

  print("== Nivel 1 con filtro: solo escrituras ==");
  printjson(comercial.setProfilingLevel(1, { filter: { op: { $in: ["insert", "update", "remove"] } } }));
  printjson(comercial.getProfilingStatus());

  print("== Tamaño máximo de system.profile (colección limitada) ==");
  const stats = comercial.runCommand({ collStats: "system.profile" });
  printjson({ capped: stats.capped, maxSize_bytes: stats.maxSize });

  print("");
  print("Ahora vuelve a ejecutar 04-operaciones-app.sh y luego 05-leer-system-profile.js:");
  print("deben aparecer solo update, insert y remove; la consulta (find) ya no.");
})();
