// =====================================================================
// 05-mongodb-trazabilidad / 10-instantanea-privilegios.js
// Tema 3.1: control compensatorio — instantánea periódica de privilegios
// Ejecútalo ANTES y DESPUÉS del paso 11.
//
// load("/practicas/05-mongodb-trazabilidad/10-instantanea-privilegios.js")
// =====================================================================
(() => {
  const usuarios = db.getSiblingDB("admin")
    .runCommand({ usersInfo: { forAllDBs: true } }).users
    .map(u => ({ user: u.user, db: u.db, roles: u.roles }));

  const r = db.getSiblingDB("auditoria").instantaneas_privilegios.insertOne({
    momento: new Date(),
    tomada_por: db.runCommand({ connectionStatus: 1 }).authInfo.authenticatedUsers,
    usuarios: usuarios
  });

  print("Instantánea guardada en auditoria.instantaneas_privilegios: " + r.insertedId);
  print("Total de instantáneas: " + db.getSiblingDB("auditoria").instantaneas_privilegios.countDocuments());
  usuarios.forEach(u => print("  " + u.user + "@" + u.db + " -> " + u.roles.map(x => x.role + "@" + x.db).join(", ")));
})();
