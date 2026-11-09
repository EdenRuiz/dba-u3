// =====================================================================
// 05-mongodb-trazabilidad / 09-correlacion-conexion.js
// Tema 3.2: "Correlacionar por conexión"
// El evento de cambio del perfilador NO dice quién lo hizo; dice qué conexión (ctx).
//
// load("/practicas/05-mongodb-trazabilidad/09-correlacion-conexion.js")
// =====================================================================
(() => {
  load("/practicas/05-mongodb-trazabilidad/00-bitacora.js");
  const log = bitacora();

  const cambios = log.filter(e => /profiler/i.test(e.msg));
  if (cambios.length === 0) {
    print("No hay eventos de cambio del perfilador en memoria (¿se reinició el servidor?).");
    return;
  }

  cambios.forEach(ev => {
    print("== Cambio de configuración ==");
    printjson({ t: ev.t, ctx: ev.ctx, msg: ev.msg, attr: ev.attr });

    const quien = log
      .filter(a => a.ctx === ev.ctx && a.msg === "Successfully authenticated")
      .map(a => ({ t: a.t, ctx: a.ctx, user: a.attr.user, db: a.attr.db }));

    print("-- Autenticación en la MISMA conexión (" + ev.ctx + "):");
    printjson(quien.length ? quien : "No hay evidencia: la autenticación ya no está en memoria");
  });

  print("");
  print("La correlación solo es válida DENTRO del mismo periodo de ejecución:");
  print("los números de conexión y la memoria de getLog se reinician con el servidor.");
})();
