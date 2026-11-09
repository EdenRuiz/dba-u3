// =====================================================================
// 05-mongodb-trazabilidad / 12-comparar-instantaneas.js
// Tema 3.1: "Lo que responde una instantánea"
//
// load("/practicas/05-mongodb-trazabilidad/12-comparar-instantaneas.js")
// =====================================================================
(() => {
  const col = db.getSiblingDB("auditoria").instantaneas_privilegios;
  const [nueva, anterior] = col.find().sort({ momento: -1 }).limit(2).toArray();

  if (!anterior) {
    print("Necesitas al menos DOS instantáneas (ejecuta 10 antes y después del 11).");
    return;
  }

  const clave = u => u.user + "@" + u.db;
  const roles = u => new Set(u.roles.map(r => r.role + "@" + r.db));
  const previo = new Map(anterior.usuarios.map(u => [clave(u), roles(u)]));
  const actual = new Map(nueva.usuarios.map(u => [clave(u), roles(u)]));

  print("Comparando " + anterior.momento.toISOString() + "  ->  " + nueva.momento.toISOString());
  let cambios = 0;

  for (const [usuario, rs] of actual) {
    const p = previo.get(usuario);
    if (!p) { print("  + Usuario NUEVO: " + usuario + " " + [...rs].join(", ")); cambios++; continue; }
    const agregados = [...rs].filter(r => !p.has(r));
    const retirados = [...p].filter(r => !rs.has(r));
    if (agregados.length) { print("  + " + usuario + " ganó: " + agregados.join(", ")); cambios++; }
    if (retirados.length) { print("  - " + usuario + " perdió: " + retirados.join(", ")); cambios++; }
  }
  for (const usuario of previo.keys()) {
    if (!actual.has(usuario)) { print("  - Usuario ELIMINADO: " + usuario); cambios++; }
  }
  if (!cambios) print("  Sin cambios de privilegios entre ambas instantáneas.");

  print("");
  print("¿Quién lo agregó?  NO lo responde.   ¿Cuándo exactamente?  NO: solo entre dos instantáneas.");
  print("Un control compensatorio reduce el riesgo, pero NO sustituye a la auditoría y debe documentarse.");
})();
