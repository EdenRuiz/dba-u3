# POL-01 — Acceso

> Plantilla para la Actividad 6. Base `comercial` de Comercializadora Norte (PostgreSQL y MongoDB).
> Debe responder: **¿Quién solicita, quién aprueba, cada cuánto se revisa?**

| Campo | Contenido |
| --- | --- |
| **Objetivo** | _Qué riesgo reduce_ |
| **Alcance** | _Datos, sistemas y ambientes_ |
| **Regla** | _Una a tres oraciones VERIFICABLES_ |
| **Responsable** | _Quién decide / quién ejecuta_ |
| **Excepciones** | _Cuándo puede omitirse y quién lo autoriza_ |
| **Evidencia** | _Qué registro concreto demuestra que se cumplió (o "hoy no existe")_ |
| **Revisión** | _Cada cuánto se revisa_ |

**Pistas del laboratorio:** `information_schema.role_table_grants` (E2), `db.getUsers()`, las instantáneas de `auditoria.instantaneas_privilegios` en MongoDB, la conciliación de `GRANT`/`REVOKE` de la práctica 08-07.

## Autoverificación

- [ ] La regla nombra un registro que alguien puede revisar (no "con cuidado", "cuando sea necesario").
- [ ] La evidencia existe en el laboratorio o está declarada como "hoy no existe".
- [ ] No contradice a otra política (revisa en especial POL-03 contra POL-05).
