// =====================================================================
// 05-mongodb-trazabilidad / 08-bitacora-accesos.js
// Tema 3.2: "Acceso fallido en mongod"
//
// load("/practicas/05-mongodb-trazabilidad/08-bitacora-accesos.js")
// =====================================================================
(() => {
  load("/practicas/05-mongodb-trazabilidad/00-bitacora.js");
  const log = bitacora();

  print("== Accesos FALLIDOS ==");
  log.filter(e => e.c === "ACCESS" && /fail/i.test(e.msg))
     .map(e => ({ t: e.t, id: e.id, ctx: e.ctx, msg: e.msg,
                  user: e.attr && e.attr.user, client: e.attr && e.attr.client,
                  error: e.attr && e.attr.error, result: e.attr && e.attr.result }))
     .slice(-4)
     .forEach(printjson);

  print("== Accesos EXITOSOS (últimos 4) ==");
  log.filter(e => e.c === "ACCESS" && e.msg === "Successfully authenticated")
     .map(e => ({ t: e.t, ctx: e.ctx, user: e.attr.user, db: e.attr.db,
                  client: e.attr.client, result: e.attr.result }))
     .slice(-4)
     .forEach(printjson);

  print("== Nombre de la aplicación declarado por cada conexión (metadatos del cliente) ==");
  log.filter(e => e.attr && e.attr.doc && e.attr.doc.application)
     .map(e => ({ t: e.t, ctx: e.ctx, appName: e.attr.doc.application.name, remote: e.attr.remote }))
     .slice(-4)
     .forEach(printjson);

  print("");
  print("El cliente recibió el mismo mensaje en ambos fallos; el servidor distingue");
  print("contraseña incorrecta (AuthenticationFailed) de usuario inexistente (UserNotFound).");
})();
