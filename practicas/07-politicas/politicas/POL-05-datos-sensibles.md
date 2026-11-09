# POL-05 — Datos sensibles

> Plantilla para la Actividad 6. Base `comercial` de Comercializadora Norte (PostgreSQL y MongoDB).
> Debe responder: **¿Quién accede, con qué justificación, cómo se registra?**

| Campo | Contenido |
| --- | --- |
| **Objetivo** | _Qué riesgo reduce_ |
| **Alcance** | _Datos, sistemas y ambientes_ |
| **Regla** | _Una a tres oraciones VERIFICABLES_ |
| **Responsable** | _Quién decide / quién ejecuta_ |
| **Excepciones** | _Cuándo puede omitirse y quién lo autoriza_ |
| **Evidencia** | _Qué registro concreto demuestra que se cumplió (o "hoy no existe")_ |
| **Revisión** | _Cada cuánto se revisa_ |

**Pistas del laboratorio:** `COMMENT` de las columnas `rfc` y `telefono` (08-04), auditoría de objeto con `pgaudit` (04), el perfilador en nivel 2 registra filtros con datos personales (05), la bitácora puede contener contraseñas (02-10).

## Autoverificación

- [ ] La regla nombra un registro que alguien puede revisar (no "con cuidado", "cuando sea necesario").
- [ ] La evidencia existe en el laboratorio o está declarada como "hoy no existe".
- [ ] No contradice a otra política (revisa en especial POL-03 contra POL-05).
