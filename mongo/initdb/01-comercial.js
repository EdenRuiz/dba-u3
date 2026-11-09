// =====================================================================
// 01-comercial.js  (se ejecuta UNA vez, al crear el volumen)
// Comercializadora Norte · base comercial · colección clientes
// El usuario admin (root) lo crea el contenedor con
// MONGO_INITDB_ROOT_USERNAME / MONGO_INITDB_ROOT_PASSWORD.
// Datos FICTICIOS. Contraseñas DE PRÁCTICA.
// =====================================================================

const comercial = db.getSiblingDB("comercial");

comercial.createUser({
  user: "app_ventas",
  pwd: "Ventas_Practica_2026",
  roles: [{ role: "readWrite", db: "comercial" }]
});

comercial.createUser({
  user: "soporte_ana",
  pwd: "Soporte_Practica_2026",
  roles: [{ role: "read", db: "comercial" }]
});

comercial.clientes.insertMany([
  { _id: 1, nombre: "Ana López",      correo: "ana.lopez@example.test",      rfc: "LOAA850315ABC", telefono: "6671112233", ciudad: "Culiacán" },
  { _id: 2, nombre: "Carlos Ruiz",    correo: "carlos.ruiz@example.test",    rfc: "RUMC820405H12", telefono: "6672223344", ciudad: "Mazatlán" },
  { _id: 3, nombre: "María García",   correo: "maria.garcia@example.test",   rfc: "GAMA780912XYZ", telefono: "6671234567", ciudad: "Culiacán" },
  { _id: 4, nombre: "Luis Hernández", correo: "luis.hernandez@example.test", rfc: "HELL900220QW3", telefono: "6684445566", ciudad: "Los Mochis" },
  { _id: 5, nombre: "Sofía Torres",   correo: "sofia.torres@example.test",   rfc: "TOSS870730K45", telefono: "6675556677", ciudad: "Guasave" }
]);

print("Base comercial de MongoDB lista: " + comercial.clientes.countDocuments() + " clientes");
