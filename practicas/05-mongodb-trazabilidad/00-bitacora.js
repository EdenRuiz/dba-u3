// =====================================================================
// 05-mongodb-trazabilidad / 00-bitacora.js  (función auxiliar)
// Tema 3.2: "La bitácora de mongod"
//
// mongod siempre guarda en MEMORIA sus 1024 eventos más recientes.
// getLog los devuelve como texto JSON; aquí se convierten en objetos.
// Campos: t (fecha), s (severidad), c (componente: NETWORK, ACCESS, COMMAND...),
//         id, ctx (conexión, p. ej. conn12), msg, attr
//
// Uso (sesión de administrador):
//   load("/practicas/05-mongodb-trazabilidad/00-bitacora.js")
//   bitacora().filter(e => e.c === "ACCESS").slice(-5)
// =====================================================================

globalThis.bitacora = function () {
  return db.adminCommand({ getLog: "global" }).log.map(l => JSON.parse(l));
};

print("Función bitacora() disponible. Eventos en memoria: " + bitacora().length);
