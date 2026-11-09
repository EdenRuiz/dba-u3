# Expediente de auditoría interna — base `comercial`

**Organización:** Comercializadora Norte S.A. de C.V. (ficticia)
**Elaboró:** _nombre, matrícula, grupo_
**Fecha:** _AAAA-MM-DD_
**Edición de los gestores:** PostgreSQL _versión_ · MongoDB _versión_ Community

---

## 1. Alcance

_Bases, colecciones, ambientes y periodo revisado. Qué queda fuera._

## 2. Configuración de auditoría (E1, E3, E6)

| Mecanismo | Gestor | Configuración vigente | Evidencia |
| --- | --- | --- | --- |
| Bitácora del servidor | PostgreSQL | `log_statement = ...`, `log_connections = ...` | E1 |
| Tabla de auditoría con disparador | PostgreSQL | `trg_auditoria_clientes` habilitado | E3 |
| `pgaudit` (si se usó) | PostgreSQL | `pgaudit.role = ...` | E1 |
| Perfilador | MongoDB | nivel ..., filtro ... | E6-1 |
| Bitácora de `mongod` | MongoDB | `getLog` en memoria / archivo | E6-3 |

## 3. Bitácora interpretada (al menos tres eventos)

| # | Línea (resumida, sin secretos) | Tipo | Quién · cuándo · desde dónde | Prueba | No prueba |
| --- | --- | --- | --- | --- | --- |
| 1 | | | | | |
| 2 | | | | | |
| 3 | | | | | |

**Cronología del incidente del RFC de María García (id = 3):**

| # | Hora (UTC) | Usuario | Cliente | Tipo | Qué ocurrió | Fuente |
| --- | --- | --- | --- | --- | --- | --- |
| — | Sin registro | — | — | Datos | Primer cambio del RFC: **no hay evidencia** (registro apagado) | — |
| 1 | | | | | | |

## 4. Elementos de gobierno

- **Propietario del dato:** _..._ · **Custodio:** _..._ · **Usuarios:** _..._
- **Entrada de catálogo:** _CAT-01 (anexo-catalogo.csv)_
- **Diccionario:** _diccionario-clientes.csv; para MongoDB, documento externo_

## 5. Conservación

| Registro | Periodo propuesto | Justificación | Dónde se conserva | Al vencer |
| --- | --- | --- | --- | --- |
| | | | | |

## 6. Políticas (POL-01 a POL-06)

_Resumen de cada regla y su evidencia. Enlaza a `practicas/07-politicas/politicas/`._

## 7. Conciliación de cambios

_Resultado de `08-gobierno-datos/07-conciliacion.sql`: autorizadas, sin folio, hallazgos._

## 8. Hallazgos

| ID | Hallazgo | Severidad | Impacto | Recomendación | Decisión (propietario) |
| --- | --- | --- | --- | --- | --- |
| H-01 | | | | | |

## 9. Limitaciones y riesgos aceptados

| Limitación | Verificado o documentado | Control compensatorio |
| --- | --- | --- |
| MongoDB Community no registra cambios de privilegios | Verificado (05-11) | Instantáneas de privilegios |
| MongoDB no conserva el valor anterior | Verificado (05-05) | — |
| | | |

## 10. Índice de evidencias con hash

_Pega aquí el contenido de `evidencias/expediente/SHA256SUMS` y `evidencias/mongodb/SHA256SUMS`._

```text

```
