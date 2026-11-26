**Alumno** Eden Uziel Ruiz Olea
# Expediente de auditoría interna — base `comercial`

**Organización:** Comercializadora Norte S.A. de C.V. (ficticia)
**Elaboró:** [Tu nombre, matrícula, grupo]
**Fecha:** 2026-11-25
**Edición de los gestores:** PostgreSQL 16.16 (`pgaudit` 16.1) · MongoDB Community

---

## 1. Alcance

* **Bases y colecciones incluidas:** Base `comercial` en PostgreSQL (`public.clientes`, `auditoria.cambios_clientes`, esquema `gobierno` y bitácora del servidor) y trazabilidad en MongoDB Community (`E6-1` a `E6-4`).
* **Ambiente y periodo:** Entorno dockerizado `dba-u3` con evidencias generadas el 2026-11-25.
* **Qué queda fuera:** Sistemas productivos externos, infraestructura física y clientes de aplicación no incluidos en las prácticas.

## 2. Configuración de auditoría (E1, E3, E6)

| Mecanismo | Gestor | Configuración vigente | Evidencia |
| --- | --- | --- | --- |
| Bitácora del servidor | PostgreSQL | Ver `E1-configuracion-registro.csv` | E1 |
| Tabla de auditoría con disparador | PostgreSQL | Disparador de auditoría activo en `clientes` | E3 |
| `pgaudit` (si se usó) | PostgreSQL | `pgaudit` 16.1, `pgaudit.log = role, ddl`, `pgaudit.role = auditor_datos` | E1 |
| Perfilador | MongoDB | Configuración exportada en `E6-1-edicion-y-perfilador.json` y `E6-2-system-profile.jsonl` | E6-1 |
| Bitácora de `mongod` | MongoDB | Bitácora exportada en `E6-3-bitacora-mongod.jsonl` | E6-3 |

## 3. Bitácora interpretada (al menos tres eventos)

| # | Línea (resumida, sin secretos) | Tipo | Quién · cuándo · desde dónde | Prueba | No prueba |
| --- | --- | --- | --- | --- | --- |
| 1 | `starting PostgreSQL 16.16 (Debian 16.16-1.pgdg13+1) on x86_64-pc-linux-gnu` | Arranque de motor | Proceso principal `[1]` · `2026-11-26 04:37:35.295 UTC` · contenedor PostgreSQL | El inicio del servicio y compilación del motor | La identidad de usuarios finales ni operaciones sobre tablas |
| 2 | `listening on IPv4 address "0.0.0.0", port 5432` | Red / escucha | Proceso principal `[1]` · `2026-11-26 04:37:35.295 UTC` · `0.0.0.0:5432` | Que PostgreSQL quedó escuchando en el puerto 5432 | Que exista una conexión autenticada exitosa de un cliente específico |
| 3 | `database system is ready to accept connections` | Estado del motor | Proceso principal `[1]` · `2026-11-26 04:37:35.337 UTC` · servidor PostgreSQL | Que la instancia terminó recuperación/arranque y acepta conexiones | Autorización o legitimidad de las consultas ejecutadas después |

**Cronología del incidente del RFC de María García (id = 3):**

| # | Hora (UTC) | Usuario | Cliente | Tipo | Qué ocurrió | Fuente |
| --- | --- | --- | --- | --- | --- | --- |
| — | Sin registro | — | — | Datos | Primer cambio del RFC: **no hay evidencia** (registro apagado) | — |
| 1 | [Completar con `06-conservacion-interpretacion/02-cronologia.sql`] | [Usuario] | id = 3 (María García) | Datos | [Evento registrado] | [Tabla/bitácora] |

## 4. Elementos de gobierno

* **Propietario del dato:** Gerencia Comercial (`CAT-01`); Auditoría de clientes (`CAT-02`): Por definir
* **Custodio:** DBA
* **Usuarios:** `app_ventas (ventas)`, `soporte_ana (consulta)` (`CAT-01`); Auditoría interna (`CAT-02`)
* **Entrada de catálogo:** `CAT-01` (`anexo-catalogo.csv` / `catalogo-comercial.csv`)
* **Diccionario:** `diccionario-clientes.csv`; para MongoDB, documento externo de esquema/colecciones

## 5. Conservación

| Registro | Periodo propuesto | Justificación | Dónde se conserva | Al vencer |
| --- | --- | --- | --- | --- |
| Bitácora del servidor (`E5-bitacora.log` / `bitacora.log`) | [Ej. 90 días / 1 año] | Trazabilidad y respuesta a incidentes (`POL-03`) | Repositorio/respaldo con hash SHA-256 | [Archivado o depuración controlada] |
| Auditoría de datos (`E3`, `E4`) | [Ej. 1 a 5 años] | Control de cambios sobre datos sensibles (`rfc`, `telefono`) | Base de datos / exportación resguardada | [Retención legal o depuración] |
| Evidencias MongoDB (`E6-1` a `E6-4`) | [Ej. 90 días] | Correlación de eventos y snapshots de privilegios | Carpeta de evidencias con `SHA256SUMS` | [Depuración tras cierre] |

## 6. Políticas (POL-01 a POL-06)

* **POL-01 (Acceso):** `practicas/07-politicas/politicas/POL-01-acceso.md` — Evidencia: `E2-privilegios-vigentes.csv`, `E6-4-instantaneas-privilegios.jsonl`.
* **POL-02 (Respaldo):** `practicas/07-politicas/politicas/POL-02-respaldo.md` — Evidencia: [Completar].
* **POL-03 (Retención):** `practicas/07-politicas/politicas/POL-03-retencion.md` — Evidencia: `E5-bitacora.log`, `bitacora.log.sha256`.
* **POL-04 (Restauración):** `practicas/07-politicas/politicas/POL-04-restauracion.md` — Evidencia: [Completar].
* **POL-05 (Datos sensibles):** `practicas/07-politicas/politicas/POL-05-datos-sensibles.md` — Evidencia: `anexo-catalogo.csv`, `E3-disparador-auditoria.csv`.
* **POL-06 (Cambios en producción):** `practicas/07-politicas/politicas/POL-06-cambios-produccion.md` — Evidencia: `anexo-hallazgos.csv`, `07-conciliacion.sql`.

## 7. Conciliación de cambios

* **Resultado de `08-gobierno-datos/07-conciliacion.sql`:** **1 autorizada**, **26 sin folio** y **27 en total** (folios registrados en `gobierno.solicitudes_cambio`: `CAM-2026-014` aprobado por Comité de cambios y `CAM-2026-015` sin aprobador ni ventana).

## 8. Hallazgos

| ID | Hallazgo | Severidad | Impacto | Recomendación | Decisión (propietario) |
| --- | --- | --- | --- | --- | --- |
| H-01 | 26 de 27 cambios conciliados carecen de folio (`sin_folio = 26`) y `CAM-2026-015` no cuenta con aprobador ni ventana | Alta | Cambios en `produccion` sin trazabilidad formal de autorización | Exigir folio aprobado y ventana en `gobierno.solicitudes_cambio` antes de aplicar cambios | [Pendiente / Aceptado / En proceso] |

## 9. Limitaciones y riesgos aceptados

| Limitación | Verificado o documentado | Control compensatorio |
| --- | --- | --- |
| MongoDB Community no registra cambios de privilegios | Verificado (05-11) | Instantáneas de privilegios (`E6-4-instantaneas-privilegios.jsonl`) |
| MongoDB no conserva el valor anterior | Verificado (05-05) | — |
| Ausencia de evidencia previa a la activación de bitácoras/disparadores | Verificado (02-03 / 06-01) | Registrar cambios con folio y verificar integridad mediante SHA-256 |

## 10. Índice de evidencias con hash

```text
cecf58c23ed69469d72c2cdcad016976e99d4e66cdb3c81383d4b6664933399e  E1-configuracion-registro.csv
2073367faa339163e52612307b6f5778ddafeec6a4550bea291848c8fc3afd7e  E2-privilegios-vigentes.csv
295889f461f5269f3f52459977005f38ad0523c7