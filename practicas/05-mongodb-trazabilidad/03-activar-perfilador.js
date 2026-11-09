// =====================================================================
// 05-mongodb-trazabilidad / 03-activar-perfilador.js
// Tema 3.2: "Activar el perfilador"
//   0 = apagado (por defecto) · 1 = lentas (> slowms) o con filtro · 2 = todas
//
// load("/practicas/05-mongodb-trazabilidad/03-activar-perfilador.js")
// =====================================================================
(() => {
  const comercial = db.getSiblingDB("comercial");

  print("== setProfilingLevel(2) devuelve el nivel ANTERIOR ==");
  printjson(comercial.setProfilingLevel(2));

  print("== Estado actual ==");
  printjson(comercial.getProfilingStatus());

  print("Ahora ejecuta en tu terminal: docker compose exec mongo bash /practicas/05-mongodb-trazabilidad/04-operaciones-app.sh");
})();
