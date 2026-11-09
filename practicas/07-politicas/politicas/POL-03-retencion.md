# POL-03 — Retención

> Plantilla para la Actividad 6. Base `comercial` de Comercializadora Norte (PostgreSQL y MongoDB).
> Debe responder: **¿Cuánto se conservan datos y bitácoras? ¿Qué pasa al vencer?**

| Campo | Contenido |
| --- | --- |
| **Objetivo** | _Qué riesgo reduce_ |
| **Alcance** | _Datos, sistemas y ambientes_ |
| **Regla** | _Una a tres oraciones VERIFICABLES_ |
| **Responsable** | _Quién decide / quién ejecuta_ |
| **Excepciones** | _Cuándo puede omitirse y quién lo autoriza_ |
| **Evidencia** | _Qué registro concreto demuestra que se cumplió (o "hoy no existe")_ |
| **Revisión** | _Cada cuánto se revisa_ |

**Recuerda:** el DBA no inventa plazos legales: usa periodos relativos o "a confirmar con el área jurídica". Conflicto conocido: el cliente 6 se borró de `clientes`, pero sus datos siguen en `auditoria.cambios_clientes` (práctica 03-06).

## Autoverificación

- [ ] La regla nombra un registro que alguien puede revisar (no "con cuidado", "cuando sea necesario").
- [ ] La evidencia existe en el laboratorio o está declarada como "hoy no existe".
- [ ] No contradice a otra política (revisa en especial POL-03 contra POL-05).
