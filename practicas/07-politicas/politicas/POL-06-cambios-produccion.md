# POL-06 — Cambios en producción  ·  EJEMPLO COMPLETO

> Úsalo como modelo para redactar POL-01 a POL-05. Retoma la definición de **ambiente** de la Unidad I.

| Campo | Contenido |
| --- | --- |
| **Objetivo** | Evitar cambios de estructura o de privilegios no autorizados en producción |
| **Alcance** | Base `comercial` (PostgreSQL y MongoDB), ambiente de producción |
| **Regla** | Todo cambio en producción requiere una solicitud con folio aprobada por el Comité de cambios y se ejecuta dentro de la ventana autorizada. El DBA concilia cada mes las sentencias `CREATE`, `ALTER`, `DROP`, `GRANT` y `REVOKE` de la bitácora con las solicitudes aprobadas |
| **Responsable** | Decide el Comité de cambios, ejecuta el DBA, concilia una persona distinta del DBA |
| **Excepciones** | Emergencia que detiene la operación. Se ejecuta con aviso al propietario y la solicitud se registra en las 24 horas siguientes |
| **Evidencia** | Tabla `gobierno.solicitudes_cambio` + bitácora exportada con hash + acta de conciliación (salida de `08-gobierno-datos/07-conciliacion.sql`) |
| **Revisión** | Anual, o después de cualquier cambio no autorizado detectado |

## Cómo se verifica en el laboratorio

```sql
\i /practicas/08-gobierno-datos/07-conciliacion.sql
```

| Sentencia en la bitácora | Folio | ¿Autorizado? |
| --- | --- | --- |
| `ALTER TABLE clientes ADD COLUMN canal_alta ...` | CAM-2026-014 | Sí |
| `ALTER TABLE clientes DISABLE TRIGGER trg_auditoria_clientes` | — | **Hallazgo** |
| `GRANT UPDATE ON clientes TO app_ventas` | — | Por revisar |

## Limitación declarada

En MongoDB Community los cambios de privilegios **no quedan en ninguna bitácora**. Para esa base, la evidencia de POL-06 es la comparación de instantáneas de privilegios (control compensatorio), que no dice quién ni cuándo exactamente.
